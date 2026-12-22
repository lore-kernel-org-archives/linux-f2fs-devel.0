Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC42606A337
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FhIp17nc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lyvTe9mh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j73jWcrr;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EexlmhXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C8BN2nGhvFFFH15ey6hUM5IyOi2LC/6iV1TijgQHnp8=; b=FhIp17ncfJBszU
	ImbTp7bodeKnm10jxixq8uTNfOUUmgmU9xL+mohht7AzssYIj2Lx1Z4BtFD0LGyE0k8z2xjjvJWgA
	A/NxBYoGhqMHBqowLWL3hR9lb7mIswampGy4ZyqM6w3tqyUzB4dfAr8aUxr5W2Ywh3X3DAIHlszXH
	2g0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfu3M-000000006f8-3VjE;
	Tue, 22 Dec 2026 07:12:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xfu3L-000000006f1-3qWY
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 07:12:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qXNjQZFxHXwWJ7FBCoCtUMmrPki94H/crbh+AvPr4Ec=; b=lyvTe9mhcOQDsm5Og7AWsNrMsX
 6rmxp35+jbyiGqf/OfZwmFgGUB+tCTF9whQNt6Mwqqxrmu2j2cGzewxdsFVOo8nO8Qlw+Pkn5qQog
 +HakLxOMtgf1f/Ku4Ou5XgQNsV4PCWv7hV1pSP1G4YfMtMY4REnDzTz/V6ruC+P2bPPE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qXNjQZFxHXwWJ7FBCoCtUMmrPki94H/crbh+AvPr4Ec=; b=j73jWcrrwE5Y6U8J5dy14C1EfB
 yp+DnDssuB08nqWmuIVFYZXBtSlGk+/Wkia4sXQPj6qyUADvQ66mZfkMD6by3q0yJU2UHd/hy1zOV
 8igF5rFwE4h9wiyE8QeQkzecZLHaKMYVuREaC6A5O1T+Udl3j3NwOFPjz0xbnk6xy/Qg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfu3J-000000008IP-0miX
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 07:12:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C448A44D03;
 Tue, 22 Dec 2026 07:12:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5B61F000DA;
 Tue, 22 Dec 2026 07:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797923567;
 bh=qXNjQZFxHXwWJ7FBCoCtUMmrPki94H/crbh+AvPr4Ec=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=EexlmhXf+vvc4Fr7A7i2ErRdYkwy51UrnRKW/VEZ1Cl2dvwA0vbaL9LhnnXcUC4db
 XrzA/JtW9qIgLYe/MMTsAxcWK2Fzqik+ckkas5uPzwJuNRInDtOy+XLOnfR/LLzDYQ
 nHFgRJjHH9x/mQfN3XvD+YempY+0jLHuY81FP0iMcI09x1v2z2cVHRHSqrh3EjK7+U
 Mc+9n9WKUdcjPFdgYHhr2plTUn2ymivwKuETI3ekjx9kSE9iBDoxUWeUK6SNkTgkuf
 RBO8fJZA4JvP7Bbe6kzoZt/8cJXHE5ezzkRvhU8rRJSdFFGlXa9iVb00sIxV5XIkuH
 k1UQM+LJVV92A==
Message-ID: <0efb18cd-f745-48e1-a569-57f84e144bca@kernel.org>
Date: Tue, 22 Dec 2026 15:12:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: syzbot <syzbot+d60be66dd00b4490fa96@syzkaller.appspotmail.com>,
 edwards@nvidia.com, hemanth.selam@gmail.com, jaegeuk@kernel.org,
 jgg@ziepe.ca, kartikey406@gmail.com, leon@kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, michael.j.ruhl@intel.com, mrgolin@amazon.com,
 syzkaller-bugs@googlegroups.com, yishaih@nvidia.com
References: <6aed92ff.a716b02e.a4a62.0000.GAE@google.com>
Content-Language: en-US
In-Reply-To: <6aed92ff.a716b02e.a4a62.0000.GAE@google.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfu3J-000000008IP-0miX
Subject: Re: [f2fs-dev] [syzbot] [rdma?] [f2fs?] memory leak in
 radix_tree_insert (3)
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

#syz set subsystems: rdma

On 11/6/26 16:42, syzbot wrote:
> syzbot has found a reproducer for the following issue on:
> 
> HEAD commit:    d68ce4e71248 Merge tag 'mm-core-7.4-rc2' of git://git.kern..
> git tree:       git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> console output: https://syzkaller.appspot.com/x/log.txt?x=1781772d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=4361b1bb937ae1c4
> dashboard link: https://syzkaller.appspot.com/bug?extid=d60be66dd00b4490fa96
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=169572fd580000
> 
> AI-generated root cause summary:
> In lib/radix-tree.c:__radix_tree_create(), intermediate radix_tree_node
> (xa_node) structures are allocated and linked into parent slots as the function
> descends through tree levels (shift -= RADIX_TREE_MAP_SHIFT). If a subsequent
> node allocation fails with -ENOMEM before reaching the leaf slot,
> __radix_tree_create() returns the error immediately without unwinding or
> deleting the newly allocated empty intermediate nodes. Consequently, slot-based
> iterators such as radix_tree_for_each_slot() used during cleanup (e.g. in
> uverbs_destroy_api() -> uapi_remove_range()) never encounter the empty nodes
> (which have count == 0), causing those radix_tree_node objects to leak when the
> containing object is destroyed.
> 
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d60be66dd00b4490fa96
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+d60be66dd00b4490fa96@syzkaller.appspotmail.com
> 
> BUG: memory leak
> unreferenced object 0xffff8881102cb918 (size 576):
>   comm "syz.1.20", pid 6842, jiffies 4294945826
>   hex dump (first 32 bytes):
>     0c 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
>     00 ef c5 11 81 88 ff ff 30 b9 2c 10 81 88 ff ff  ........0.,.....
>   backtrace (crc c4ea6eb8):
>     kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
>     slab_post_alloc_hook mm/slub.c:4733 [inline]
>     slab_alloc_node mm/slub.c:5033 [inline]
>     kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
>     radix_tree_node_alloc.constprop.0+0x81/0x1a0 lib/radix-tree.c:276
>     __radix_tree_create lib/radix-tree.c:624 [inline]
>     radix_tree_insert+0x140/0x390 lib/radix-tree.c:712
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:27 [inline]
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:16 [inline]
>     uapi_add_get_elm+0x61/0x140 drivers/infiniband/core/uverbs_uapi.c:41
>     uapi_merge_obj_tree drivers/infiniband/core/uverbs_uapi.c:178 [inline]
>     uapi_merge_def+0x4c4/0xb60 drivers/infiniband/core/uverbs_uapi.c:297
>     uapi_merge_def+0xf0/0xb60 drivers/infiniband/core/uverbs_uapi.c:286
>     uverbs_alloc_api+0x85/0xc50 drivers/infiniband/core/uverbs_uapi.c:659
>     ib_uverbs_create_uapi drivers/infiniband/core/uverbs_main.c:1140 [inline]
>     ib_uverbs_add_one+0x1b1/0x350 drivers/infiniband/core/uverbs_main.c:1196
>     add_client_context+0x290/0x480 drivers/infiniband/core/device.c:755
>     enable_device_and_get+0x106/0x250 drivers/infiniband/core/device.c:1375
>     ib_register_device drivers/infiniband/core/device.c:1503 [inline]
>     ib_register_device+0x4fe/0x7f0 drivers/infiniband/core/device.c:1441
>     siw_device_register drivers/infiniband/sw/siw/siw_main.c:71 [inline]
>     siw_newlink drivers/infiniband/sw/siw/siw_main.c:433 [inline]
>     siw_newlink+0x36a/0x3f0 drivers/infiniband/sw/siw/siw_main.c:415
>     nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1859
>     rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
>     rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
>     netlink_unicast_kernel net/netlink/af_netlink.c:1335 [inline]
>     netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1361
> 
> BUG: memory leak
> unreferenced object 0xffff88811021f488 (size 576):
>   comm "syz.1.20", pid 6842, jiffies 4294945826
>   hex dump (first 32 bytes):
>     06 09 00 00 00 00 00 00 18 b9 2c 10 81 88 ff ff  ..........,.....
>     00 ef c5 11 81 88 ff ff a0 f4 21 10 81 88 ff ff  ..........!.....
>   backtrace (crc 8219f7d7):
>     kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
>     slab_post_alloc_hook mm/slub.c:4733 [inline]
>     slab_alloc_node mm/slub.c:5033 [inline]
>     kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
>     radix_tree_node_alloc.constprop.0+0x81/0x1a0 lib/radix-tree.c:276
>     __radix_tree_create lib/radix-tree.c:624 [inline]
>     radix_tree_insert+0x140/0x390 lib/radix-tree.c:712
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:27 [inline]
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:16 [inline]
>     uapi_add_get_elm+0x61/0x140 drivers/infiniband/core/uverbs_uapi.c:41
>     uapi_merge_obj_tree drivers/infiniband/core/uverbs_uapi.c:178 [inline]
>     uapi_merge_def+0x4c4/0xb60 drivers/infiniband/core/uverbs_uapi.c:297
>     uapi_merge_def+0xf0/0xb60 drivers/infiniband/core/uverbs_uapi.c:286
>     uverbs_alloc_api+0x85/0xc50 drivers/infiniband/core/uverbs_uapi.c:659
>     ib_uverbs_create_uapi drivers/infiniband/core/uverbs_main.c:1140 [inline]
>     ib_uverbs_add_one+0x1b1/0x350 drivers/infiniband/core/uverbs_main.c:1196
>     add_client_context+0x290/0x480 drivers/infiniband/core/device.c:755
>     enable_device_and_get+0x106/0x250 drivers/infiniband/core/device.c:1375
>     ib_register_device drivers/infiniband/core/device.c:1503 [inline]
>     ib_register_device+0x4fe/0x7f0 drivers/infiniband/core/device.c:1441
>     siw_device_register drivers/infiniband/sw/siw/siw_main.c:71 [inline]
>     siw_newlink drivers/infiniband/sw/siw/siw_main.c:433 [inline]
>     siw_newlink+0x36a/0x3f0 drivers/infiniband/sw/siw/siw_main.c:415
>     nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1859
>     rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
>     rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
>     netlink_unicast_kernel net/netlink/af_netlink.c:1335 [inline]
>     netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1361
> 
> connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF
> 
> 
> ---
> If you want syzbot to run the reproducer, reply with:
> #syz test: git://repo/address.git branch-or-commit-hash
> If you attach or paste a git patch, syzbot will apply it before testing.



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
