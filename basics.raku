# Raku Basic Features Demo

# ===== 变量和数据类型 =====
say "=== 变量和数据类型 ===";
my $name = "Alice";
my $age = 25;
my $price = 19.99;
my $is-active = True;

say "Name: $name, Age: $age, Price: $price, Active: $is-active";

# ===== 数组和列表 =====
say "\n=== 数组和列表 ===";
my @fruits = <Apple Banana Orange>;
say "Fruits: @fruits[]";
say "First fruit: @fruits[0]";

# 添加元素
@fruits.push: "Mango";
say "After adding: @fruits[]";

# 列表操作
say "Last three: @fruits[*-3..*]";

# ===== 哈希表 =====
say "\n=== 哈希表 ===";
my %person = :name("Bob"), :age(30), :city("Beijing");
say "Name: %person<name>";
say "Age: %person<age>";
say "City: %person<city>";

# ===== 条件语句 =====
say "\n=== 条件语句 ===";
my $score = 85;
given $score {
    when $_ >= 90 { say "Grade: A" }
    when $_ >= 80 { say "Grade: B" }
    when $_ >= 70 { say "Grade: C" }
    default { say "Grade: D" }
}

# ===== 循环结构 =====
say "\n=== 循环结构 ===";

# for 循环
say "For loop:";
for 1..3 -> $i {
    say "  Count: $i";
}

# for with list
say "ForEach:";
for @fruits -> $fruit {
    say "  Fruit: $fruit";
}

# ===== 函数 =====
say "\n=== 函数 ===";

sub greet($name = "Guest") {
    return "Hello, $name!";
}

sub add($a, $b) {
    return $a + $b;
}

say greet("World");
say "5 + 3 = " ~ add(5, 3);

# 链式调用
say "5 + 3 = { add(5, 3) }";

# ===== 正则表达式 =====
say "\n=== 正则表达式 ===";
my $text = "Hello World 123";
say "Text: $text";

if $text ~~ /World/ {
    say "Found 'World' in the text!";
}

my $email = "test@example.com";
if $email ~~ /<.alpha>+ '@' <.alpha>+ '.' <.alpha>/ {
    say "Valid email: $email";
}

# ===== 字符串操作 =====
say "\n=== 字符串操作 ===";
my $s = "  Hello, Raku!  ";
say "Original: '$s'";
say "Trimmed: '$s.trim()'";
say "Upper: {$s.trim().uc}";
say "Lower: {$s.trim().lc}";

# ===== 列表推导式 =====
say "\n=== 列表推导式 ===";
my @nums = 1..10;
my @doubled = $_ * 2 for @nums;
say "Doubled: @doubled[]";

my @evens = grep { $_ %% 2 }, @nums;
say "Evens: @evens[]";
