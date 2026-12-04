Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B22606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bKqBl4i7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cZr8Jm8R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MWjK/dRY;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jV9I/9KP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kuKT+w/BSxu4WJKy0DAqVcTWqCMZHE+4+08tDNK9ttg=; b=bKqBl4i7MOT5k0be7eGgerDYdn
	czjg0nGbg0NbKyJyuLmvfEBik8bGm5fggofqYRChkTXm8XWFeNBKHv27PfQbW9WGUGlvYHZkxZWKu
	krQuWnb1oRvFD9rSBuU/RdoXIKcvb9Bl6gFcSPY10S3w6FXlYsjsuDjsVlBp+UsQ/iNE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZJDV-000000004GM-3B6P;
	Fri, 04 Dec 2026 02:40:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZJDT-000000004GE-2ZSD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 02:40:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=; b=cZr8Jm8R5iqvCx3zwThfJDbBnj
 v1Mvu8/xld39GDefamX/g/ir52vbMHJVWCeCc2yYPxYEK0WPCXM2GUhHRI2V13UImbSgrEJcFgjZf
 iJthiAFpztJCV2xF25+Nur+f8PfOv8tTiJ4AoLAeMQ1jsNoucmtQUXDBNimaUD2AVAT4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=; b=MWjK/dRYBin8XDnc//UmNqhdP6
 ew3NGXGR2RRlXOrLXT7Y2EbjI4+1f5Z/8F+a+tp5PJ6U50LIznL1Tl8o1yfWVdshhP2/3vqceJlQN
 EwQE4hBWFZYwhAb/Xfp1VdpJmuPcxMFIDnB1zu6EftJBBZ9VkxKpe56T2MBz9rsq2RYk=;
Received: from mail-oo2-f2.google.com ([74.125.231.130])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJDT-000000000md-13H8
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 02:40:07 +0000
Received: by mail-oo2-f2.google.com with SMTP id
 46e09a7af769-862a50e0f92so107884a34.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 18:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796352001; cv=none;
 d=google.com; s=arc-20260327;
 b=lWfRVTuhcxn85nF1oz6VKvkEQqr4CafUMP0nWLlilMSw7xY496F3Lp1RjvUq258QmJ
 8kEuv425RQ8sjqnhLLLAWsnMsrrNgQivZNz4DdVlPsxWxj8OwY0c2hFuIULao2z8EIGz
 puj0cFXJF+cHiGjQFv2hB2qDTMG9DVHQK/638LsJqtspKlL34LF4lGxG8mWy7/0AxNMS
 PTAd7E43gcKbkMu5Tz6nIUkSuS+KYe7K/zp/p7p+EYCIeWH3P2ZLkZZ2vGZ0bOnoc0ya
 fVdRhntxVbaz1qFq8nT6b15WQzkCoeBrzG4tsTKobyc/f4rtZh0ZICTfkCuhbhNRmbWU
 r3xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 fh=Niin9j0E8Ll3UdqP2bvvWkPTrY5N0ubFRP8/l3a1kXA=;
 b=SA3Kuh6sd4uQGXO8bN/jfXOw7i68NgIFtGB2/Xf4ypiVsOEHXn2B7F/58GIc8btrEm
 mztXC9frzEtbwFnIbUjyxuCtIJqx2jQQCVaJHMMAtIjY3U7H5fCAT9uO+/Z5OxHCEbuB
 uLgs+KP8ZfpALQYXEifUI2+g+Dyt5wNod4C3AYVWQjmxFA+6nIx+mbNqGUsCIUdk5DFO
 GzCq+3s7UPjcDGj5yAULvbNWRy+IP7AKGXBvrfXM3QvY4fkeDm4qv1xVgZ+0kT+rnykJ
 ni2LnqKRBvoduLaQ5GoHZlVGjNNb/Tl2k5SqXLH4W/DTHemL+jHpB4/4kMGts8r9o8mr
 UrcQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796352001; x=1796956801; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 b=jV9I/9KPaxtEkFq9xzzd/UBWNs/B804DfmgWMKtrCK6Iq7wP2vTEjUWIK8Psh5Tdmg
 KBdKPxg5Ygh+mSlS1FQqFEbg9gEHL44qaGidpG/yKh+uhPhlApwXyD9nykT3fEehuzEd
 4OKxJO9QUPSdpDTw9hTjrLwq3lFg6uYRUjDRj3qopYCCmI+5yBOvaQZ3d3EQq3TIzmF4
 G2xta78dJE9klIfoXETqJLXle19B0PjYECtRZMMF6Tuuf+YWAIdT1P7kHAYAT5g5P5Vg
 iK8QHh0Q9dimuSo1pf9AT3Yk9Ox6+hEVa/CD+QQ9F1f8t+MFWRRtG0yzytQg2EPYln2A
 QEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796352001; x=1796956801;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 b=dxjh0Au3duu+zXv5GjLjVmQnIRUfxxa8ULMll4+eIhblGaotpUbOZxHZeGbDjThh81
 UJi5nQ72SZgI+jFDONeLGEwj6xbsro5INpzTWUP7EJFkHoqhUykT4LLbASl1j67sn9vT
 qa+MAvjzGKc91cPSi7LEwcBxAbmM9Ovoivgs1H0iBzlXSg0rH4YJWa8O0MNg1HaXYGiX
 diEUJTqVNMdQ0F1jZJm5A36+deu5vyRmQoegKpI++/jgqiF43v3DPCstj7iaOKOiOfPU
 fyNq1MPuoFLLJxOY7cLzruUu7f6iUloSYC+jSkacnlyg+APusxInHxd5b6gjbgvt8YwX
 +oaA==
X-Gm-Message-State: APuU4Z8Kd/mFGNbu2i4JBPpOYNWxg7NiMLBUC8QCWRdn5S7Q4HH25S0b
 tLmu2X1do2DsbEfMh3E8+DieeC6U09vN/WehofLYPj/VooZxTt+8iZ8VNlF4nZZZaDHJ98UK3oR
 /GPkVaxKvmnkQfSwic2e0MMZEEonDQFE=
X-Gm-Gg: AZFdTZeViK14rtyL9U0KtYyfZH0HoT4zQGiT6YW/K6zgvejhHr9apFrp1A77Q3gOfWJ
 fKlwTYFcYazPR7Tf49Qa/laAcMe8uDQWFE48fc9Np2AtZcY+xutR647ULxJcY9t/76PVAZdJdQz
 lGmQNJemdwIyuR2s9caqQ/MdxK95ye1+JeRdHhLJeVf+Y6abkJjSzrWNIruH0T/ZxOncxrbY2HK
 BB/9Pn2JCrSq646Uz17ZnGz9DupdMdAarZJbHTEJMYgey2tG4zLuBnT72GPUhm7EKYS5lKIq3ni
 H6Zuam52VOIJK6te/ncnVJYKNfPl3soU20ZFJb3Wu4DgqMGpJ2z07HdH8LZmH4I1jv5mHhfX1j5
 O7x2PQBhZLwWbGpPXlvWyjW1d1qR3elPUKg23CpYL8KluJwaA+THaS9M2KrpsatIhfAezTz++Rv
 JiIhFW2jo5Bw4kDDyLYe7AL+hrAB0f2ARua9mNzHGnNsuyehiKdsD1
X-Received: by 2002:a05:6820:55d0:20b0:6cd:3fdc:a932 with SMTP id
 006d021491bc7-71bf22d1495mr357790eaf.79.1796352001457; Thu, 03 Dec 2026
 18:40:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117173757.15066-1-dennylin0707@gmail.com>
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 18:39:50 -0800
X-Gm-Features: Aa3M54rTh3ym4SGNXsZxMb8WvW12Ufm0eeIIGOqZqji9h61IACSLtqTaMi8082s
Message-ID: <CAGEkeHcjO5mr91FSQcskTD0yaVHdCiP3C1Pgh1GwhmejjwoxCA@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZJDT-000000000md-13H8
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in move range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jaegeuk, Chao,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
