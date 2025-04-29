import { createConsumer } from "@rails/actioncable"

const token = document.cookie
  .split('; ')
  .find(row => row.startsWith('session_token='))
  ?.split('=')[1]

export default createConsumer(`/cable?session_token=${token}`)
