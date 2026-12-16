<?php
// مشغّل اختبارات صغير لفحص ملفات kits/arabic-ux بـ CI بدون تثبيت PHPUnit. الاستعمال: php tests/php-mini-runner.php kits/arabic-ux/laravel
namespace PHPUnit\Framework\Attributes { #[\Attribute(\Attribute::TARGET_METHOD|\Attribute::IS_REPEATABLE)] class DataProvider { public function __construct(public string $m){} } }
namespace PHPUnit\Framework { class TestCase {
 public function assertSame($e,$a){ if($e!==$a) throw new \Exception("expected ".var_export($e,true)." got ".var_export($a,true)); }
 public function assertNull($a){ $this->assertSame(null,$a);} public function assertFalse($a){ $this->assertSame(false,$a);} } }
namespace {
 $base=$argv[1]; require "$base/app/Support/ArabicText.php"; require "$base/app/Support/PalestinianPhone.php";
 $p=0;$f=0;
 foreach (glob("$base/tests/Unit/*.php") as $file) { require $file; $cls='Tests\\Unit\\'.basename($file,'.php'); $r=new ReflectionClass($cls);
  foreach($r->getMethods() as $m){ if(!str_starts_with($m->name,'test_')) continue; $sets=[[]];
   foreach($m->getAttributes(PHPUnit\Framework\Attributes\DataProvider::class) as $at){ $sets=$cls::{$at->newInstance()->m}(); }
   foreach($sets as $name=>$args){ try{ (new $cls)->{$m->name}(...$args); $p++; } catch(Throwable $e){ $f++; echo "FAIL $cls::{$m->name} [$name]: ",$e->getMessage(),"\n"; } } } }
 echo "pass $p fail $f\n"; exit($f?1:0);
}
