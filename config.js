import { loadEnvFile } from 'node:process'

loadEnvFile('.env')

export default {
    token: process.env.RENOVATE_GITHUB_TOKEN
}
