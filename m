Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8C606A326
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YIAw5BHH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gvY1+Cf7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HpUFlS9+;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJlJvF3c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:MIME-Version:References:In-Reply-To:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=nnvO6Jt6aC2MG/QY4jXe7O1T+PjZc+Ax+pRl6kYDBKA=; b=YIAw5BHHTo/kwOXUTb7KcgJJE5
	NW6ai3xa9+Wy+wXaqLFvE9KY6qajnHRnOdbAdAhO67HiId7/lVlvzSBXOfDJB3AFbuAaL6p++OnPN
	o8utnuwhkWH/VruDIEDtLUHcpGF/qZLAtIJOH29SW5tz+vZpMKpH8xY1p47eLOFT9/b8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgiyB-000000005qd-2RKy;
	Thu, 24 Dec 2026 13:34:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <fanjingbo1@gmail.com>) id 1xgiyA-000000005qW-3Krd
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 13:34:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 MIME-Version:References:In-Reply-To:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=; b=gvY1+Cf7lY08oHDL5Yqb0O9rJM
 gniXv2ccO9yhhW13jmntRzAr47WpteSlE0N7Qr7DO3tGQ+mJJg9iihqPLkEFe6n0g3k9zUbuMomO9
 Ga11hpyMwtNzZAiWFo4VvGymrGqpvZ6BfPKeQd/lKLeMRVhTIjQPqD7q/9XqX17dQoJc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:References:
 In-Reply-To:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=; b=HpUFlS9+aPAeM9zKV/9LaEVjO3
 j5UGELiMBwtS/PFzhkzDlONXfkrd9E8GJOoj8r6UEa2vbnpkcELSz5VNB06YsATH0ZuRYcla6kXy8
 ylnUCek+L/WoNe3RcLnty6DLl4pDw88cjvGlpvzow99fLhmUigW1HioOdLbuIE1QGRfM=;
Received: from mail-lj1-f181.google.com ([209.85.208.181])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgiy8-000000005qi-0B8c
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 13:34:58 +0000
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso29121371fa.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 05:34:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798119289; cv=none;
 d=google.com; s=arc-20260327;
 b=OfVOE7l55MiTTW9WDYB2yJOYb0xv6XdVtrmOYVu4EZwPEggjXW5lzZ3xlCnYInKoUC
 DBODtY4N4jy2rE6uk2KkBQGqX2cSwGomYmph/77hLVCmUC1/9X1fYGj5PcpX8A356HOx
 PvhsZxOHyvddbDzikYJErWN3NGINxa2Dl9iNUqRk706I7B8sVj0Fd1FLdPlUjNNldihr
 qr+GapeFkET9WaMMHiLGPyWpXdOaT2svDrrwOC/dHACd3JVLZrAAugYiyQWAua8Q4km/
 iry/RH7uVwKE7ion3/6nxyntxpCD0U8DxSlHSQMhW8a6ZUtW4dY5RwuJzyLIFZqoZDjp
 kACg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
 fh=Htv0YWA9W+z/TYnXZ8D0gd0hJtXBc0sti3l3AIQpdsk=;
 b=J/gb8CYiQXIZBUzv3HulFY937crRVp19q4lc24zQVO/TJ254R3TaCOuhqV7mVqIsGJ
 RPNXBdXKADSmeib7t1wy9amvh0K/wsIeYBHUk8FPSHh2i7AlgR1YTtUqrOUGePhsktLz
 pG3ZjaE94a96IiTmTWMG3EJQzmVNTAdBCXs0ndI4FSPNGfTaDOsMTPiyijSa/+pFZhaP
 Jimx6o1lq5GDW3N5S5tPe6C8IRPaU/KPnqLiUDO7m3o3yqarJmeuYzmWut7vRgE9owFs
 RQ9axas33zdokdgEbPnVMC75KU9Tw1XGrVO5hHPGDXAwlPDu8riXg0AV58pSy4skRb7u
 od1g==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798119289; x=1798724089; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
 b=sJlJvF3cwS631egol2egz7fwMTGGSxl1oN+WNbbiuVgMo5ukxRrs34v52wGpT1UJdU
 2aG6Ayi3smaZSNtCuPcwR9o90nivEZe8/NMhbPigpB+reecSghY3Tdbie2YGUYt+6mxV
 aoPBcwdbk6qPLjsl4OXOO1w+LKGOZBEcWV2fGMNUuRe517YRKDv3ea/v69HU/SUV+0Xw
 qdx+ki+ZInq//mDOk8nfiGoptx95Q7aXy/IE3/slYgHfbzWd37rYE2SM2k8yG/NY3U0E
 lg1VaCPstYK2snsusMVAwa4Dg6lYbazFd62aj2tr8hlSBTSTxReQh/xyAaB5rCPAmODa
 8aVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798119289; x=1798724089;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
 b=dHMn1KDs4DBneI4wrxg4lzOchw+hw1SEPC0JjbSo00pETLWRx/q/LUhKbUL9zCBEXp
 M916BjIt3LO7wMPusi/fx0YK3HMNsve1wqFyUWLpn77Jz12zlqPDDrsJYLDQxnVY2BKC
 NU7siOea74PZH9WJrTl1X9x3+Fs7eLMfNgzs0/XuDwlnqC7lUEMXUi2GO2lUbgKaYlsF
 2Z+rpcaZ8LlMB7FPbl8i+xTSCAqDuF5XwteOvtdLRZUWUCnp4pT5mpWZA2lHAUuiIQJe
 Io9FPnHCneoEypecDJ4Ri8uMD4f7epbezboGgCLfw90pYcmf9N5YVUkp442SYx1HxSHX
 ZyNA==
X-Forwarded-Encrypted: i=1;
 AL+hErExhCw2zP5sUFLyPoXrEvyUA2uzO+CM9+leg0n42EAku6MPm7A5PLbJ9l1WBiLxWhtOV2pR41um8wKVPDvwn96R@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEFVg3HI+C6ngvJubY9fzwoXxpExQ/n7bPPjngZoMyzhoDuj7Hz
 FpSBI6NuM7joXR5+3qFaxAAFY8KrDH4xP5vh0H0DnyyaMh9BnZ95L1oMWGzN8qCR6b4YqxvldfT
 nhoFJ2a0tut2hlCSLTmRVOQPqZvrZQ+A=
X-Gm-Gg: AZFdTZc25MWCoj+7rCV5mfcnBUs9k+TS9+octytMxfqrBWESILrpcYKVqe3zH/VVKXP
 GMmp5WBt6WyBYuHg5PWxoOq+Tc7ouDet84gdVkl2kv6HIxivBbDu7+WO34ZSU59LFJQFD6tZ3L+
 ybghGd5tavtDuJrp9ZjU8UpQfPFyF79jS2Ma9ijhzea5ELeOD4ssncgWwU1rflugvqCuBEgD4Vr
 ZlKGAOxMLNCKUG6ThvwKoFQNzduG8N5DkuEPIKB6tCfRQI9lzh7tWDCDo5/HTCzTA0854uqSo/H
 VC1lsAx87TRQeYMMnoLfD2Sgf9h9NtiEp6xohiuWD5u+HhAgSaLhtYu4idUX9LSitnT5JceaflC
 LVSVF5skLSoMvAkBLbnhbVcBBneSzqsDk0eExVR2rb8GWlrFmbkIzYZVFug==
X-Received: by 2002:a05:651c:a346:b0:3b0:4264:9896 with SMTP id
 38308e7fff4ca-3c253b5986dmr25710531fa.4.1798119289000; Thu, 24 Dec 2026
 05:34:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 05:34:48 -0800
In-Reply-To: <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
 <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Thu, 24 Dec 2026 05:34:48 -0800
X-Gm-Features: Aa3M54qBihHmrK8bhAUrqWnVTojDZHLfbWosr77QZeKPIkfxaOCXFauR_y_rjoU
Message-ID: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
To: Daejun Park <daejun7.park@samsung.com>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xgiy8-000000005qi-0B8c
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
 linux-f2fs-devel@lists.sourceforge.net, pdaejun@gmail.com,
 Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daejun,

Thanks for pointing out the multi-device issue in my patch.

On Thu, Dec 24, 2026 at 07:48:36PM +0900, Daejun Park wrote:
> +	if (!atomic || flush_all) {
>  		ret = f2fs_wait_on_node_caches_writeback(sbi, seq_id);

On a single device, a strict fsync() with has_append set gets here
with atomic true and flush_all false. We still skip the wait and the
flush at flush_out. Even with 3/3, fsync() can return before the last
node bio completes.

I'll drop the flush elision from v2. Even on one device,
f2fs_submit_cache_write() can submit a plain node bio that's still
in flight when the last bio's preflush runs. Waiting for both bios
doesn't guarantee the earlier write is durable.

I'd keep the caller's atomic flag unchanged and pass a separate
atomic_node flag to f2fs_fsync_node_caches(). That restores the
node writeback wait and the call to f2fs_issue_flush() here while
keeping your flush_all handling.

I plan to send v2 of my patch on top of your series once it settles.
Let me know if you or the maintainers prefer a different order.

Thanks,
Jingbo


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
