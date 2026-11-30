
# FROM evoapicloud/evolution-api:v2.3.8

# # Generate Prisma Client during the image build.
# RUN npx prisma generate --schema ./prisma/postgresql-schema.prisma

# # Bypass the inherited startup script that attempts
# # to modify the read-only runtime filesystem.
# ENTRYPOINT ["npm", "run", "start:prod"]

FROM evoapicloud/evolution-api:v2.3.8

RUN npx prisma generate --schema ./prisma/postgresql-schema.prisma \
  && ln -s /tmp/evolution/instances /evolution/instances

ENTRYPOINT ["sh", "-c", "mkdir -p /tmp/evolution/instances && exec npm run start:prod"]