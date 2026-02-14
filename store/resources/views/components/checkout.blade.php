{{-- ................................................................................................. --}}
<form id="checkout" class="block shadow-md bg-blue-300 mx-1 my-4" action="{{ route('checkout.store') }}" method="post"
    dir="rtl">
    @csrf
    <div class="mx-auto p-1 md:p-4  py-2">
        <!-- Delivery Address -->
        @if ($message = Session::get('order_error'))
            <div class="p-1 md:p-4  
                        w-full text-center shadow-lg
                        mb-4 text-sm text-red-800 rounded-lg bg-red-50"
                role="alert">
                <span class="font-blod block py-2">
                    فشل اتمام الطلب
                    (حاول مرة أخرى)
                </span>
            </div>
        @endif

        <div class="mb-8">
            <h1 class="text-3xl font-bold text-center mb-4">
                املئ الاستمارة لتأكيد طلبيتم
            </h1>
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul>
                        {{-- @foreach ($errors->all()[0] as $error) --}}
                        <li class="text-red-700 px-3 font-semibold italic">{{ $errors->all()[0] }}</li>
                        {{-- @endforeach --}}
                    </ul>
                </div>
            @endif

            <section>
                <div class="grid grid-cols-2 gap-4">
                    <div class="mt-4 col-span-2 sm:col-span-2 md:col-span-1">
                        <label for="name" class="block text-sm font-medium text-gray-700 mb-1">
                            الاسم
                            <span class="text-[10px] text-red-600">(*)</span>
                        </label>
                        <input type="text" id="name" value="{{ request()->old('name', '') }}" name="name"
                            required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none">
                    </div>
                    <div class="mt-4 col-span-2 sm:col-span-2 md:col-span-1">
                        <label for="phone" class="block text-sm font-medium text-gray-700 mb-1">
                            رقم الهاتف

                            <span class="text-[10px] text-red-600">(*)</span></label>
                        <input type="text" id="phone" value="{{ request()->old('phone', '') }}" name="phone"
                            required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none">
                    </div>
                    <div class="mt-4 col-span-2">
                        <label for="address" class="block text-sm font-medium text-gray-700 mb-1">العنوان
                            <span class="text-[10px] text-red-600">(*)</span>
                        </label>
                        <input type="text" id="address" value="{{ request()->old('address', '') }}" name="address"
                            required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none">
                    </div>

                    @if (isset($product))
                        @if ($product->colors->isNotEmpty())
                            <section class="col-span-2 grid grid-cols-[auto,fr]" id="select-color-container">
                                <label for="color" class="block text-sm font-medium text-gray-700 mb-1">
                                    اختر اللون <span class="text-[10px] text-red-600">(*)</span>
                                </label>

                                <div class="grid grid-cols-[auto,1fr] gap-2 items-start p-0">
                                    <!-- معاينة اللون المحدد -->
                                    <p id="colorPreview" class="w-[35px] h-[35px] rounded-full"
                                        style="background-color: {{ $product->colors->first()->hex_code ?? '#fff' }};">
                                    </p>

                                    <select {{-- value="{{$product->colors->first()->id}}" --}} name="color" id="colorSelect"
                                        class="w-full flex-1 p-2 border rounded-md text-gray-700 focus:ring focus:ring-blue-300">
                                        @foreach ($product->colors as $color)
                                            <option class="text-center" value="{{ $color->id }}"
                                                data-color="{{ $color->hex_code }}">
                                                {{ $color->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                                <!-- Script لتغيير لون المعاينة -->
                                <script>
                                    document.getElementById('colorSelect').addEventListener('change', function() {
                                        let selectedOption = this.options[this.selectedIndex];
                                        let color = selectedOption.getAttribute('data-color');
                                        document.getElementById('colorPreview').style.backgroundColor = color;
                                    });
                                </script>
                            </section>
                        @endif
                        @if ($product->sizes->isNotEmpty())
                            <section class="col-span-2 grid grid-cols-[auto,fr]" id="select-size-container">
                                <label for="size" class="block text-sm font-medium text-gray-700 mb-1">
                                    اختر
                                    القياس المناسب لك
                                    <span class="text-[10px] text-red-600">(*)</span>
                                </label>
                                <div>
                                    <select {{-- value="{{$product->sizes->first()->id}}" --}} name="size" id="sizeSelect"
                                        class="w-full flex-1 p-2 border rounded-md text-gray-700 focus:ring focus:ring-blue-300">
                                        @foreach ($product->sizes as $size)
                                            <option class="text-center" value="{{ $size->id }}">
                                                {{ $size->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </section>
                        @endif
                    @endif



                    {{-- <div class="mt-4 col-span-2">
                        <label for="city" class="block text-sm font-medium text-gray-700 mb-1">المدينة
                            <span class="text-[10px] text-red-600">(*)</span>
                        </label>
                        <input type="text" id="city" value="{{ request()->old('city', '') }}"
                            name="city"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none">
                    </div>
                    <div class="mt-4 col-span-2">
                        <label for="remarks" class="block text-sm font-medium text-gray-700 mb-1">
                            ملاحظات
                        </label>
                        <textarea type="text" id="remarks" value="{{ request()->old('remarks', '') }}" name="remarks"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none"></textarea>
                    </div> --}}
                    <input id="cart_field" type="hidden" name="cart" value="">
                    <input id="product" type="hidden" name="product" value="{{ $product->slug ?? null }}">
                </div>
            </section>
        </div>


        <button type="submit"
            class="w-full inline-block bg-blue-600 text-center text-white py-3 rounded font-semibold mb-4">
            تأكيد الطلب
        </button>
    </div>

</form>
{{-- ................................................................................................. --}}
