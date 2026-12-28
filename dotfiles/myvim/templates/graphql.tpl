const { ApolloServer, gql } = require('apollo-server');

const typeDefs = gql`
  type Query {
    health: String
  }
`;

const resolvers = {
  Query: {
    health: () => 'OK',
  },
};

const server = new ApolloServer({ typeDefs, resolvers });
// {{*cursor*}}
server.listen().then(({ url }) => console.log(`GraphQL server started at ${url}`));
{{*end*}}