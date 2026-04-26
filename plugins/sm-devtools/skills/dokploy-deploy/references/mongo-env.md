# MongoDB Environment Configuration

> [!IMPORTANT]
> The password placeholder below is **not** a real value. Look up your MongoDB user password in the Dokploy MongoDB service settings (Services → MongoDB → Environment) before using these variables.

## Environment Variables for Dokploy

Copy these variables to the Environment tab in Dokploy, replacing `<MONGO_APP_PASSWORD>` with the actual password from your MongoDB service, and `<database_name>` with your database name:

```env
MONGO_HOST=infrastructure-mongodb-a02ma6
MONGO_PORT=27017
MONGO_APP_USER=smadmin
MONGO_APP_PASSWORD=<MONGO_APP_PASSWORD>
MONGO_NAME=<database_name>
```

## Connection String Format

The connection string MUST include `?authSource=admin` because the user is created in the admin database:

```
mongodb://smadmin:<MONGO_APP_PASSWORD>@infrastructure-mongodb-a02ma6:27017/<database_name>?authSource=admin
```

## Code Configuration

### NestJS with Typegoose/Mongoose

Ensure the config builds URI with authSource:

```typescript
const getMongoUri = (configService: ConfigService): string => {
  const authSource = configService.get('MONGO_AUTH_SOURCE') || 'admin'
  return (
    'mongodb://' +
    configService.get('MONGO_APP_USER') +
    ':' +
    configService.get('MONGO_APP_PASSWORD') +
    '@' +
    configService.get('MONGO_HOST') +
    ':' +
    configService.get('MONGO_PORT') +
    '/' +
    configService.get('MONGO_NAME') +
    '?authSource=' +
    authSource
  )
}
```

### Direct Mongoose Connection

```typescript
import mongoose from 'mongoose'

const uri = `mongodb://${process.env.MONGO_APP_USER}:${process.env.MONGO_APP_PASSWORD}@${process.env.MONGO_HOST}:${process.env.MONGO_PORT}/${process.env.MONGO_NAME}?authSource=admin`

mongoose.connect(uri)
```

## Creating a New Database

Databases are created automatically when first document is inserted. No manual creation needed.

To verify database exists, use Mongo Express: https://mongo.smargelov.com

## Common Errors

### MongoServerError: Authentication failed
- Missing `?authSource=admin` in connection string
- Wrong password (verify in Dokploy MongoDB service)

### MongoNetworkError: connect ECONNREFUSED
- Wrong MONGO_HOST (must use internal Docker hostname)
- MongoDB service not running
