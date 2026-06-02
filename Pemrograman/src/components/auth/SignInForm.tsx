"use client";
import Input from "@/components/form/input/InputField";
import Label from "@/components/form/Label";
import Button from "@/components/ui/button/Button";
import React, { useState } from "react";

export default function SignInForm() {
  const [showPassword] = useState(false);
  return (
    <div className="flex min-h-screen items-center justify-center bg-blue-600 px-4">
      
      <div className="w-full max-w-[450px] rounded-[30px] bg-[#ececec] px-10 py-12 shadow-lg">
        <div>
          <div>
            <form>
              <div className="space-y-6">
                <div>
                  <Label>
                    Username <span className="text-error-500">*</span>{" "}
                  </Label>
                  <Input placeholder="Username" type="text" />
                </div>
                <div>
                  <Label>
                    Password <span className="text-error-500">*</span>{" "}
                  </Label>
                  <div className="relative">
                    <Input
                      type={showPassword ? "text" : "password"}
                      placeholder="Enter your password"
                    />
                    
                  </div>
                </div>
                <div>
                  <Button className="w-full" size="sm">
                    Login
                  </Button>
                </div>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  );
}
