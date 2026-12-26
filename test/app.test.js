const request = require("supertest");
const { expect } = require("chai");

// This test checks that the health endpoint of the running server returns ok.
// In CodeBuild, we run the server in the background for testing.

describe("Health Check", function () {
  it("should return status ok", async function () {
    const res = await request("http://localhost:3000").get("/health");
    expect(res.status).to.equal(200);
    expect(res.body).to.have.property("status", "ok");
  });
});
