Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85664606A338
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 04:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VH0qOW/P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CvpqmHZI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WguLx0Ta
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:List-Unsubscribe-Post:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Owner; bh=8KCSZMFwwacQrLcYEUS+ZbdgFh6zT09ZZzrLlQ+kmE4=; b=VH0qOW/PBfoi4L
	YoJsT71pDEjUjtpleIO3/IYFDCw+tOrjcU1TPZcw8UxKFA0P+0KqxOR+YkT0eTeYb8l637I80js/0
	v1idZYr1JO0lmns9M4S8Adr0UFGBSXMYRoJA42vlqlbHbSe7+rm6tp4ELRJxVUh4/ueeubbi1mCNs
	xGw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfrHF-000000008Sp-49h4;
	Tue, 22 Dec 2026 04:15:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <admin@mail12.agpzoup.net>) id 1xfrHE-000000008Si-3C1c
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 04:15:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :List-Unsubscribe-Post:List-Unsubscribe:Message-ID:Date:Subject:To:From:
 Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
 List-Id:List-Help:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bDdvqVHOGaRIf1f5nmke9zLnX4Bq61x4KWkX/Bk+FLA=; b=CvpqmHZITOjVzYYMdYtVvdXFRh
 4ojuDfqOU/dtpJKOUMDfFsw2onveSrVUjJL2WPM0nYq2PYBC8nRbLYF4iYNw1nKu15fdYTdnlQsbM
 OUxcQ6uYGdqNAlfa/HHfjO4VwKgbmj1gXYBNt8g/dgjMjuoXjaIcQHxIGpq8QN1g5/xY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:List-Unsubscribe-Post
 :List-Unsubscribe:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bDdvqVHOGaRIf1f5nmke9zLnX4Bq61x4KWkX/Bk+FLA=; b=WguLx0TanI4bnDBVAdqt7s28cC
 saifgnwaFz5B534YMgK1rxbluYLNpIeE1KMQLn74HN8NCKTwXEWLDHJ7fqyzp92KqbkeCGIhw8JVR
 1Jga6lWejI30x7vWoDG1Zb0VZqhIICSssnepu4ud7V8TSxdXHS+prYiQsnd+qJ3BitmM=;
Received: from mail12.agpzoup.net ([20.242.79.65])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfrHE-000000005oj-19z5
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 04:15:04 +0000
From: =?utf-8?B?5rWL6K+V?=<admin@mail12.agpzoup.net>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 03:58:16 +0000
Message-ID: <1797911896856.1719783065.3580413.33904255@mail12.agpzoup.net>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.5 (+)
X-Headers-End: 1xfrHE-000000005oj-19z5
Subject: [f2fs-dev] =?utf-8?b?5rWL6K+VIOKAlCBTU0gg5o6n5Yi25Zmo?=
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

44GT44KT44Gr44Gh44Gv44CBCuOBk+OCjOOBr+ODhuOCueODiOODoeODvOODq+OBp+OBmeOAggpJ
RDogMGNkNjI0ZGYK5pmC6ZaTOiAyMDI2MTIxMV8wMDQ1NDAKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QK
TGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3Vy
Y2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
