Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4639C606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Yd5UMoDI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gJBPJd5v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eYYjkzs4;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmXOrWrr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/M05TcdUKDz9b2N6PW/6fA1mmKQgucRAIzjc21xGksc=; b=Yd5UMoDIP0PMXP
	MOkHTi/No/R79kPI9hblDTlTAHjKouDGNo9xHO1p9lIkZRgPsJAew++jL782QUiBpALVq20aZhFbl
	TRvwHtWwvkYWuyZ00xfL2khBSkKgmHUnpHPe+LCrsp+r3n0/ToEe+J24vR7e+twGjOZ1631f1pqGS
	kn8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGjk-000000005Iu-48xm;
	Wed, 09 Dec 2026 12:25:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGjk-000000005Io-0wMr
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:25:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hhpuBKDKvmjEW06T3GCsftLlAbCpgX6rGn8DZLavxrQ=; b=gJBPJd5vcrdjFK6DO0fzXJX3Ab
 AzYkHiLXzdr/I/uesHitWxm+PtQFL8oz5ChWyShEjyiO+3fan5VvVZlvsPvLLvVg3L80JoOgA/htx
 qx9wI0/OvkqwLIsdVCQh6IKn92KbasBaApJuZwC8zg8khYUHRHhUFlPNhpLtxNx3S0mU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hhpuBKDKvmjEW06T3GCsftLlAbCpgX6rGn8DZLavxrQ=; b=eYYjkzs4Hb+WKOZulyhbzyn6gZ
 88xvBg55p8U6hEvtBcOBtEWiRzbFLzxT79Gzdm/0iNC/Q3Nl+cZPP+h9tt4tEyZigriog8GN0Sltr
 k35JNtKSsGq9qgDf5PUOK+rpr0ZIg57xVttsJaeB9/2ts8aw90b3aJ0WfZ15Z9wv70gI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGji-000000000pm-3aQm
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:25:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7027D44493;
 Wed,  9 Dec 2026 12:25:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499691F00A10;
 Wed,  9 Dec 2026 12:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819125;
 bh=hhpuBKDKvmjEW06T3GCsftLlAbCpgX6rGn8DZLavxrQ=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=ZmXOrWrrSnhAyYHwyW8Hn6Mfr6QfN/bjzKnoZEE5TIuUNqpZZ7IkDGN2cPMiU9Gle
 Q+s8j+jGvyjv/BQdgzspVSEFlY/hv8n1U7H5+eKYnFVNjQcABQs+8ZAO9FcfQnP/Lc
 LX9H++n01o7Q1tPFwx9iqdqk7oZKX4kl71/7qe4sljQQzWiRezSNy5nsXS0jTGfwad
 vYO/hsDGyxd4BRsj05uwCeD6M/BOuFcWk08ucUwBXmu7SOcKlzYp7qHCgdspI7Vbkv
 5Jeim2a8iinfJEQ+qYbPzrq/VWRXiprZ0gSSmlfZjncehxrRS/L1cAzhDBXgu6sELc
 MLqHePb4IInoA==
Message-ID: <82075873-8d2c-43ca-829e-c11a43937127@kernel.org>
Date: Wed, 9 Dec 2026 20:25:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261207235233.26615-1-dennylin0707@gmail.com>
 <20261207235233.26615-4-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261207235233.26615-4-dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGji-000000000pm-3aQm
Subject: Re: [f2fs-dev] [PATCH v3 3/3] f2fs: require write permission for
 F2FS_IOC_RESERVE_COMPRESS_BLOCKS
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
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 07:52, Hungyu Lin wrote:
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS does not check who the caller is, so
> any user who can open a file whose compressed blocks were released,
> even read-only, can reserve the blocks again, which consumes free
> space.
> 
> Require write permission on the inode. inode_permission() does not
> depend on how the file was opened, so a caller with write permission
> can still reserve the blocks through a read-only file descriptor, as
> f2fs_io does.
> 
> Fixes: c75488fb4d82 ("f2fs: introduce F2FS_IOC_RESERVE_COMPRESS_BLOCKS")
> Suggested-by: Chao Yu <chao@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
