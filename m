Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF7C606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KiVCQ0ul;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IF6SzU/d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jKJ6TIQo;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoDw9d3O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kuKT+w/BSxu4WJKy0DAqVcTWqCMZHE+4+08tDNK9ttg=; b=KiVCQ0ulNxJsbGRUH8BZzwmkOG
	mD+sCiocqFYbCsNeayJB2fcSByeUBKeGm3pq2P8S5A0KjxC8T+CB68KC5bmu6z5jxycxsUUWorUij
	fGbLwamL9aYUymC2PH/+xarbOHeo04jA8kNrufzub4MIJ+HHtl6+65lDl7i/k96T/Qpg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZJXj-000000003Cp-1OuC;
	Fri, 04 Dec 2026 03:01:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xZJXi-000000003Ch-0QDM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:01:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=; b=IF6SzU/dx5wTvW95L3GOTtdo5E
 7atOkV13G4Es+hzk16cvVOguIt5ElZcvdCJwBWIYeKPhk7QX/8qGBEfX5ZLBaFMVytpVKwXyyuFGb
 CN9IM1Bgg+1Aw+fKV0o6tSGPPFHRj39aIuOW/q4XWZfIInS4GjNW2ARk8yY1qXSbxccM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=; b=jKJ6TIQoO+gnHBpx8lBFa9bG5M
 rRSPGYEmGYSkXkbDOtIa1TgLK71OMVljuc0GsCKdUIwwA1Rhfpt3+ZxXo1+Y2futT++YOwPUfsNJe
 E5aRMg13mWz2ka2MxwtI1OlQvUROHBGWnJqqMzXkaqBLcZ9L3/slv9bBWYVL0mVYkFFU=;
Received: from mail-oo2-f2.google.com ([74.125.231.130])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJXg-0000000016c-3hhM
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:01:02 +0000
Received: by mail-oo2-f2.google.com with SMTP id
 46e09a7af769-862a50e0f92so111004a34.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:01:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796353255; cv=none;
 d=google.com; s=arc-20260327;
 b=bvbaB+GcA7QPBtBSk/ROEW3s2UVbBSlVNpZ+9D6DExto3d1PQUrbH2b7v4QWRBjQvP
 0QCMSQS/Hv2JH+WJ0ofz7pXDOyUEI6RfUNOeq7qV8yo6oNQ4Q3RvHb+ybs54AvUJEH/s
 OUlpfWtyaa5JAlxUwXNwgrCSLA7VgRU1kFtNj8QdTKUjJPI2og5NcvrLh7TPqsCOELiT
 vxeJSLYBkI687E0W5EtnCyt48Bj34M32SQPYIS0sr1H3ENIkw6H+ZiaVV7QyG0HYPgnY
 l7lbJUXAW8Bw80tcB9Ic4bIYtGdwTKQx6Zc9dYzZv2bC4II+xzzMWmk865XQPoZD3u8h
 FZyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 fh=Rz3ug4bh9P4GWLeJa08WfMR0y/BnGIeytgmiCam1+NQ=;
 b=Wh0HrMWah+RBFw7YpKPi0l/6f/ICxi4wobKpUQiaXtxrFmyr+nMKgFf5V+dX/6XCss
 N4SmrNCZuFVejzRBZ8/mBbDloI/wqjXpig9bs94mcFv/LBgZdyWWk0b3kreGeUK430+B
 Ikl4fE3G3b1rqT7PKVcX1C0oAaY8wZOM8W5bfmhYmJWT2iemqbh5dZRC083bNLV1zjR4
 3ya+m4cHjrZfpy9Ijo6u5INxt8FUyNtmwfYZtxiYbTAKe3qjp9Fd8D4micbnUuylZTsn
 z/3B2uwLXDaWc9DUSdCgb5AiWv0SJkkrZ8Bs86c/be3QgXrNq9d7sLLR5/I7/wyrLqTM
 QELQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796353255; x=1796958055; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 b=YoDw9d3OeFWscTPz5iPETRYiPOHJ449M2st8P9UkOSBezzIFlWr9RGao3mkd0+nZfc
 tX5wW3RYLoiwejw045G15w7ltABJeguoHYzJwOOoJwBN1JurQjPBLQUmiK8JMiJHHA4+
 7v6kU3TBhGPWprCEmpdl/a4d7gw9BN4ZFfi7dN0S8AQk7xEc7Hf/FhH9edY3ZFodJmox
 4XhVg2HaGTBX594nLpC0Qz6O96+W62H1n9XvZibArfx1FrNDHlOhSs4Lo+z5XORbCPyL
 79gO/KXxCtiT2FyVTdK7Ak+siDihrh4bVNodLETOhKbqNK7nDcqFWuSVwO+OYrw+P/XJ
 pScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353255; x=1796958055;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4IlDLZKe5j9UKDkR07gkGmm6sZfC9+t2RPjZOcSy1cQ=;
 b=01csCB19mrAGvs29jAnOMfHpHv14NksTUD574VjvqDIvSt7cAPi4FpwoJQFeC7ffLa
 hYwmN5NuIUoGPAXPROKsTg4sEaPIxEVDZh252dn35A1UrQd4p2r9vQ61xfRE18yD2Sgh
 XjNA75Ayd+IqWWBhsYRvI4YXvGiAF3YZRx3xQpccItFTZKCyrJVOGTtRWzbqbGWeKI0G
 Hwg05O83grZZEym/wG6nWPTiaEhZHPziIOgdQj7N5eSKMeRCseP4UzHJicFFczbKNF0y
 CMwe1dzNu3vZeXa+Yb7Hdpx3A0D2ZOMd40iXgTkXvp1ln4CEoZP44DG+4R7nx07RyQOl
 uVMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHOE4gsdYZWDAbi+cYPgXKwgSufitg3LYX4XRDZohgARXU/t019OWzFjZ40vgxdbmJ6oQT5KY03p/bHq+FJbnP/@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/ZgH6AaVFqgBGo8rrHK8sfgrDHqJBBrg257FVy+5B8NK5Q6tRW
 g6bC3ZbF2EaI3cQvXCGCYfKglUacsT3qj09MZf5yMpeR3iYjvhvN2nBh6zHFBGXSiWg/w//1OLX
 79B8mnNJ1J9zgog2eB//4kjIy7FJAsms=
X-Gm-Gg: AZFdTZcdYD7OvvAYJb/6T9KCBzosUEMD4P7MTc2HhIR8Ww6NU27nNhplfao8ZsjYNgZ
 Jv8jbhOuBJiFBTaLmLOQU6C9+LSGRXb82SN+pzH5/EzATgNxpPQBoTQAmkq2PAzJn2UZjCiKbfM
 eefXk3V+6CYSzPLg83lwSomSjXfM6/vhh6kknY6dBhbA18aA05RpieeySjtxjw+/ILOYqS6gWs4
 iys4HzgouxCiPECgHoA40h6rkH6cXa57OtbKOccm/W2whbNuXDQob93alQGmbqc6iTLmr58FXqz
 BHYlQ2m6skQxSCSpPPNHSg2FXrqfhXGJCBque1Wq9nmK1OZDEKszSedBYbOdx5/nvg0M2w6lyHe
 bbzgZ+2qPhMSTcqxV8lX3Xj1WTPl0whR+nMzWm+4vOGvFJPjMqfmS4u2QT8u8yJwJUlAvmwYWch
 d1rkYEpAVcqeJvh8B5UVY1W5eRUO+GsZPVsuEdQkYq8demcssZNSMU
X-Received: by 2002:a05:6820:3391:10b0:71a:f754:a23a with SMTP id
 006d021491bc7-71bf21b4121mr422034eaf.60.1796353255157; Thu, 03 Dec 2026
 19:00:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119130814.79404-1-dennylin0707@gmail.com>
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 19:00:43 -0800
X-Gm-Features: Aa3M54o-JCaWWaQnWdZLrfqiLxoZB7cYAoQgtFpc2Gn_ZcTa785tf8EBi0Do-Fg
Message-ID: <CAGEkeHfJcDmy=2v5KFL7Qd9HVOu5ZgRJ=uXYi0U8kV7SjjNQBQ@mail.gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZJXg-0000000016c-3hhM
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in secure trim
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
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
