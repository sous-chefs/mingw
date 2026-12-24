# frozen_string_literal: true

root = 'C:/mingw-test-msys2'
%w(mingw-w64-x86_64-gcc make).each do |name|
  msys2_package name do
    root root
  end
end

file "#{root}/hello.c" do
  content "int main(void) { return 0; }\n"
end

# gcc invokes cc1, as and ld in child processes. They need the DLLs from
# this installation rather than the hosted runner's preinstalled toolchains.
bin = "#{root}/mingw64/bin".tr('/', '\\')
execute 'compile native test program' do
  cwd bin
  environment('PATH' => "#{bin};#{ENV['PATH']}")
  command "\"#{root}/mingw64/bin/gcc.exe\" -v \"#{root}/hello.c\" -o \"#{root}/hello.exe\""
  creates "#{root}/hello.exe"
end
