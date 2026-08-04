// Jobs service — wraps Supabase database calls for the jobs table.
//
// Handles all CRUD operations: fetch, create, update, delete.
// Returns parsed Job model instances. Widgets and providers should
// never call Supabase queries directly.
//
// TODO(jobfolio): Implement fetchJobs, createJob, updateJob, deleteJob.
