package main

import (
	"context"
	"fmt"
	"net/http"
	_ "net/http/pprof"
	"slices"
	"strconv"
	"sync"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/robfig/cron"
)

const (
	Unknown = 0
	Female  = 1
	Male    = 2
)

// var Unknown1 = 1

var arr = [3]int{1, 2, 3}

type ttt struct {
	x int
}

func mapc(m map[int]ttt) {
	t := m[1]
	t.x = 10
	m[1] = t
}

type Reader interface { // interface本质就是一个指针
	ReadBook()
}

type Reader1 interface { // interface本质就是一个指针
	ReadBook1()
}

type Book struct {
	a int
}

func (t *Book) ReadBook() {
	t.a++
	fmt.Println("read a book ", t.a)
}

func (t Book) ReadBook1() {
	t.a++
	fmt.Println("read a book1 ", t.a)
}

func safeFunction() {

	defer func() {
		if r := recover(); r != nil {
			fmt.Println("Recovered from panic:", r)
		}
	}()
	defer func() {
		if r := recover(); r != nil {
			fmt.Println("Recovered from panic1:", r)
		}
	}()

	go func() {
		defer func() {
			if r := recover(); r != nil {
				fmt.Println("Recovered from panic2:", r)
			}
		}()
	}()
	go fmt.Println("Recovered from panic3:")
	panic("something went wrong")
}

var waitGroup sync.WaitGroup

func main1() {
	// gin.Default().Run()
	// var aint atomic.Int32
	// aint.Store(5)
	// ch1 := make(chan string, 1)
	// go func() {
	// 	fmt.Println("ch1111" + <-ch1)
	// }()

	// go func() {
	// 	fmt.Println("ch1222" + <-ch1)
	// }()
	// time.Sleep(time.Second)
	// ch1 <- "hello1"
	// ch1 <- "hello2"

	bkg := context.Background()
	// 返回了一个cancelCtx和cancel函数
	cancelCtx, cancel := context.WithCancel(bkg)
	waitGroup.Add(2)
	go func(ctx context.Context) {
		for {
			select {
			case <-ctx.Done():
				fmt.Println("取消中1")
				return
			default:
				fmt.Println("等待取消中1...")
			}
			time.Sleep(time.Millisecond * 200)
		}

	}(cancelCtx)
	go func(ctx context.Context) {
		for {
			select {
			case <-ctx.Done():
				fmt.Println("取消中2")
				return
			default:
				fmt.Println("等待取消中2...")
			}
			time.Sleep(time.Millisecond * 200)
		}

	}(cancelCtx)
	time.Sleep(time.Second)
	cancel()
	waitGroup.Done()
	time.Sleep(time.Second)
	cancel()
	waitGroup.Done()
	waitGroup.Wait()
	// 每天定时任务
	cron.New().AddFunc("0 0 * * *", func() {})
	funct := time.AfterFunc(time.Second*5, func() {
		fmt.Println("AfterFunc5")
	})
	go func() {
		// time.Sleep(time.Second * 6)
		funct.Stop()
		fmt.Println("AfterFunc5 stopped")
	}()

	fmt.Println("Starting program...")
	safeFunction()
	fmt.Println("Program continued after panic")
	var book Reader = &Book{}
	book.ReadBook()

	var a string = "123"
	a1 := 1
	a = strconv.Itoa(a1)
	strconv.Atoi(a)

	mmm := make(map[int]ttt)
	mmm[1] = ttt{x: 1}
	mapc(mmm)
	fmt.Println(mmm) // 输出 1，因为 t 是 ttt 的副本，修改 t 不会影响 mmm[1]
	ch := make(chan int)
	go func() {
		for i := 0; i < 5; i++ {
			ch <- i
			time.Sleep(500 * time.Millisecond)
		}
		close(ch)
	}()
	for v := range ch {
		fmt.Println("Received:", v)
	}

	map1 := make(map[int]int)
	map1[1] = 1
	map1[2] = 2
	for key, value := range map1 {
		delete(map1, 1)
		fmt.Printf("Key: %d, Value: %d\n", key, value)
	}
	arr[1] = 0
	arr := slices.Delete(arr[:], 0, 1)
	// delete(arr, 1) // This would cause a compile error since arr is an array, not a slice
	fmt.Println(arr)
	println("Hello, World!")
	num := 1
	switch num {
	case Unknown, 5:
		println("Unknown")
	case Female:
		println("Female")
	case Male:
		println("Male")
	default:
		println("Invalid Gender")
	}
	// w, _ := os.Create("heap.pb")
	// heapProfile := pprof.Lookup("heap")
	// err := heapProfile.WriteTo(w, 1)
	// if err != nil {
	// 	log.Fatal(err)
	// }

	http.ListenAndServe(":8080", nil)
	// time.Sleep(10 * time.Second)
}

func main() {
	r := gin.Default()

	r.GET("/health", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"status": "ok",
		})
	})

	// 路径参数
	r.GET("/user/:name", func(c *gin.Context) {
		name := c.Param("name")
		c.JSON(http.StatusOK, gin.H{
			"name": name,
		})
	})
	r.Run(":80")
}
