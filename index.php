<?

header('Content-Type: text/html; charset=windows-1251');

error_reporting(E_ALL);
ini_set('display_errors', 1);

mysql_connect(getenv('MYSQL_HOST'), getenv('MYSQL_USER'), getenv('MYSQL_PASSWORD'));
mysql_query('SET NAMES \'cp1251\'');
mysql_select_db(getenv('MYSQL_DATABASE'));

/*
 * Заглушки для функций
 */
$res_value = '';
function getHeadLK($text1, $text2)
{
    $text1 && $text1 .= '<br />';
    return '<div>' . $text1 . $text2 . '</div>';
}

function get_fio_info($str)
{
    return $str;
}

function getFioFromTelephon($str)
{
    return $str;
}

?>
<html>
<body>
<?

// Тестовый файл
include 'kuratori.php';

echo $res_value;

?>
</body>
</html>
