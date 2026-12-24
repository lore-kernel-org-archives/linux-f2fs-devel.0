Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B13C606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g6wPz6ML;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JSwIixEf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QPrzKJ9T;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjld0FM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=MmtAGdA0cthqnWlk5bs5drOjSeG+/3m+LJH916+a0+E=; b=g6wPz6MLuMrTpFjHvGIX40CyrJ
	qIlvkRvB+vkWkxl3RJ//CiLZar/NmxObWxwKhZKfBYXJirsQLhs4z4k4PDhWz3nVjJQLgsCKOhhmN
	bIehutc/RIsZ88tNLL/z39BWVMq8I5prudRADPlzkPZvg0HVGkw680GfV85gjun/aeTg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgsMB-000000007qC-2KGg;
	Thu, 24 Dec 2026 23:36:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <pdaejun@gmail.com>) id 1xgsMA-000000007q5-1xGy
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 23:36:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=; b=JSwIixEfhjXp/w5JeEn3KCYCjg
 S7RpZs4uOJZwmHHK4qY3ZqfxdXuMM2yDZyeE9VAvytCO3MtLcon9Ij493Ny94W/gf432RFWedpwmJ
 sJVDOS1N4vnBFeujnO2FWboDG4enfcmP/juRuH6mSOWx9gHUcgWnNOpCcEv+Tl/Kyw+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=; b=QPrzKJ9Thnta03+XtUwSoOUkl0
 bI1WCwY5nzIUqqZNc93zd0xP+MChJQSumXKcxjaz6qDf75/V6zddQHeE6sbcHR22Bf7kRwCDZ22DI
 SjO5N4/khyBJ7FjF4eP4F35TSx0nYJjsw4oJLyU90Dg8QEn9Z2iJ890g5pp+MYGtpb0Y=;
Received: from mail-pg1-f175.google.com ([209.85.215.175])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgsMA-000000006ns-0Yd8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 23:36:22 +0000
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso1257794a12.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 15:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798155376; x=1798760176; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
 b=Pjld0FM56ovh4uYrEM6HVedTNxDQsdA8PTESphwSu5FrimBkudF8crpd3obh5yzUYS
 FWkLvWIeWlZCxlO/P1yOZOXJB9DmzNE6iO4PaVG0ypDbx3J8OVqtCdN8HhL2SjRYVSCm
 TV2LZe1onPldDuksVpSt5w1Ld01hyQmI6wZlzVcO3HZDGthchWiQVpvv8Qza9zvSz8lN
 tyglmKURDMLb++shDx5KakprsraVUqRVSHO7eO1O1WKDAxkV0FBDHM4q/Q4silnkWDXf
 4Z+D1YVpI/r/DbyG85vtfECSziaofoU4F082QfXLp4ZHoPL9YR0XOomAGcX1y2nNZSUE
 N2jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155376; x=1798760176;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
 b=0FXjtuHy/vW9RGCBNXwVOSF/kOUFzg+zxdES9QRY6RwypsNnYKfu/voiEPGjcqG1wn
 y/mzmQ/hNBPqTjuwOfaEun/WttiTTSxPWn7E9IbzxNc9Mq35WBgEBoAZjCAHaOergMw+
 YRRdtQiX8y4XawUkWtmjSlTzu4reBTtThyaHL18ZOlRJz3mwoaVu18k7BZ+nidxIWcMt
 6QgIqaQt6A36HF1YO7x+4fxjl9Z4zUe0xfH2QyLGnLOSXf8AT2jUkKRbD9sCyG6AwfW8
 2abnHmkbtkN4NBLQ3SAYDPqd00ruxdv3nZFe0fHw0a4xOMOjFdvckEnBiOFQlALWO+cQ
 HPNg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMn3ot97O+zrDm9IdjK9HrRvc17HE5TpNKvjeT2y5ExJ1TroHCyvKI/JmgSbhNzwhkvyxU5Z8je/TmEIevbBUB@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFeH7LJ1JZchD3ePBSyO6c3NiobTPG8wUAeTRAmW3qvC4TV9ZVr
 XDQT6lTKNmZxhd8AzKFy9sr0NtzU9K1Oi3FO5SyjL96bnaZ6zHSew1Li
X-Gm-Gg: AZFdTZel8QzEz0eikRIt+kR+EWaRDS3vU2TurUWXxV2R3sHu81/zWiM1EJbfdYBhxCU
 LSjAX6+yIJz8Gu17yaCfRH1pOGpIE9jcq0uQiXXYjeXuwjYpt574/got2o6Hy/cM9I8F0RQCgsz
 7ttz+Qi9+YNHL4SrErHN4crJWPIpw0Z0kumfhTgsWI7bby5Bax74GJCdE39NsnrrqVNmQbSmAJG
 4chbLrGxl3KKxsACII2mI2ILMQHKIatTG3Kqe4PopbgjpLXdiSNVtHt1OQIe6jeQdM430cvbAF1
 k2pKI0Q/K7llgCutkDME0snBGKq4Pu+ixFylipiQrqHx0sz7HwoO1lp6n4jX9lG4lNHNHMJ2k9i
 Vhs+OGQsu/RPEtpV2M9VMlo75dvXH8blM9mllpRPKgUXWdEXCPjXm6ducI8xZyP+U+EUCZsidJS
 iMfbG8mrCWk6ITEIFjv8yx/m9uhkJ+Y748WQf0f6ad2ut/dQ2R+x7oCMZoOYnmOH0+1BKp1LVqp
 jHDg34w+Dszxa8Ll88ALWX4AhAPFbwWMJLmGAsNpEPtuqtQ7QpG5SyiyCpftgmIEVwTaRJmATBL
 Km9bKGcMF03/EKacuzqhOMKfF2Ji3CqMY1yFKhTOhDtOjnFrosycNy8R8gi74JaKhEt2L15TV9h
 PbRHJ
X-Received: by 2002:a05:6a21:3291:b0:3f9:9114:8048 with SMTP id
 adf61e73a8af0-430dd420c11mr9555829637.43.1798155376320; 
 Thu, 24 Dec 2026 15:36:16 -0800 (PST)
Received: from localhost.localdomain ([112.150.6.140])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a10bsm14483588a12.9.2026.12.24.15.36.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:36:15 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Jingbo Fan <fanjingbo1@gmail.com>
Date: Fri, 25 Dec 2026 08:36:10 +0900
Message-ID: <20261224233610.390001-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
 <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
 <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgsMA-000000006ns-0Yd8
Subject: Re: [f2fs-dev] [PATCH 2/3] f2fs: flush all devices before a strict
 fsync of new blocks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:34:48AM -0800, Jingbo Fan wrote:
> On a single device, a strict fsync() with has_append set gets here
> with atomic true and flush_all false. We still skip the wait and the
> flush at flush_out. Even with 3/3, fsync() can return before the last
> node bio completes.

Thanks, agreed. This series does not change that case, and your v2 is
the right place for it.

[...]
> I'd keep the caller's atomic flag unchanged and pass a separate
> atomic_node flag to f2fs_fsync_node_caches(). That restores the
> node writeback wait and the call to f2fs_issue_flush() here while
> keeping your flush_all handling.

The separate atomic_node flag looks fine to me too.

> I plan to send v2 of my patch on top of your series once it settles.
> Let me know if you or the maintainers prefer a different order.

That order works for me. I also have fixes for several processes that
fsync() one file. They touch the same code, so I will send them on top
of your v2.

Best regards,
Daejun


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
