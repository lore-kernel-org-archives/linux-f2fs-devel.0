Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F9A606A681
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nDmhCs6m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XOYJYcN3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g1+MtbOw;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN/g+Ul9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WmHxBKJWhdOlswt+ygS/xOH59Ek5zThcWf8hrUPzwA0=; b=nDmhCs6mA4a894
	tH4sADoxd6chrIf0y6WG9L01JdTtM/k5VS5AsddU/cYNj09V5AmVxw4FWwFwxvU29DpO4xKMulrA3
	jVJT7Ivr58EkFDPIMQMjQaRcjpuytjT0VUjKUDqTR2F4GWrPg1/cKBhg0AjB/EKrKklmrhZOEShzX
	xKc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbFzq-000000004Ck-0aQ5;
	Wed, 09 Dec 2026 11:38:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbFzi-000000004CS-32cm
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:37:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f2yYXFXRDPKWoThwo20CLXsiG8kceq9RFHrrMo+npT0=; b=XOYJYcN3pZChmwXHCl4cAzxvV+
 sZyZmQWN8BSQ217oXBDiclhUJd0Enzyyw6khf0pZ4M2XIUhQPw0Qc8hASdL/mm26x0LEOTNTAxGJs
 GJfOV2SHMJDJOeg7H1OlKyjWz9D+krDUgSME+VI3BFOWkpYAYbLd7a4y9I9KaT6dIFUw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f2yYXFXRDPKWoThwo20CLXsiG8kceq9RFHrrMo+npT0=; b=g1+MtbOwqitGtwceZP/hXKk9Ra
 RMvoAC/OHGURdD0eN0kAQmg5xDaoyrL4dke8HoiNxzJJ6UWfLVzPjv0SW+q8EKuMhMETC0qQglyRn
 b4m48LfiGjUPospJPU9UddSCO1Dt62FeXSXl2YWnO5fk1wuE0IYvS++e8+/E9lf7K5pk=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbFzg-0000000087Q-0YsJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:37:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7BB3E60DF3;
 Wed,  9 Dec 2026 11:37:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C91A1F0092B;
 Wed,  9 Dec 2026 11:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816270;
 bh=f2yYXFXRDPKWoThwo20CLXsiG8kceq9RFHrrMo+npT0=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=hN/g+Ul9KbcimcfyNaTfNe+aBnr86kgLDqK+YTwtromPMQhaCqRL3z3JTcWU4gw4v
 42NlPYz5dXX6dlHAW15Azv8IY8yaPK/eqvnU5MkPx35T6Jjgf0T50X9nq8r9eZyzhz
 GIbhYndbU9uBbLL2udaZOTAZfISg3JJVskAW7OH/+e4U9Drd+gx/9OKkcGn2wSkKE0
 9Np24O7XjkVccHeP44slyvCT9yoV2f0COYJcQj1lgnKTRpuR5qs2rdvp7MZQGVn4Gn
 0u1+trgsKrd33Can3ZX+XqIsZJzw17qRLdEbBhHvFWJFsWDPDYwuzMRQTXfxHwWjS7
 ViXDif8+l9D5w==
Message-ID: <611d546c-7a3c-47b5-9dfb-3ddee0e95686@kernel.org>
Date: Wed, 9 Dec 2026 19:37:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261129014106.57296-1-ndokutovich@gmail.com>
Content-Language: en-US
In-Reply-To: <20261129014106.57296-1-ndokutovich@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbFzg-0000000087Q-0YsJ
Subject: Re: [f2fs-dev] [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the
 going-down flags comment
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 09:41, Nikolai Dokutovich wrote:
> The comment above the F2FS_GOING_DOWN_* flags claims they are used by
> FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
> F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
> the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
> the line above refers to.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
