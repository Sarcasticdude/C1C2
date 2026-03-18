/* Copyright 2018 Google LLC
*
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*      http:*www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
  // Make sure this aligns with the stack pointer initialization
  //.user_stack : { *(.user_stack) }
* limitations under the License.
*/

OUTPUT_ARCH( "riscv" )
ENTRY(_start)

SECTIONS
{
  . = 0x80000000;
  .text : { *(.text) }
  . = ALIGN(0x1000);
  /*.tohost : { *(.tohost) }*/
  . = ALIGN(0x1000);
  /*.page_table : { *(.page_table) }*/
  . = 0x80020000;
  .data :
    {
      *(.data)
      *(.region_0)
      *(.region_1)
      *(.amo_0)
    }
  .bss : { *(.bss) }
  /* Stacks placed after data with guard gap — random stores to region_0/1 can't reach here */
  . = ALIGN(0x1000);
  .user_stack : { *(.user_stack) }
  . = ALIGN(0x1000);
  .kernel_stack : { *(.kernel_stack) }
  /* Extra 4KB for kernel stack to grow downward into (handler uses ~260 bytes per exception) */
  . = . + 0x1000;
  _end = .;
}
