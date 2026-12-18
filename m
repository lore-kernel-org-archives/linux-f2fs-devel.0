Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A744606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Yziwp8bQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OeQEYnL6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HrUAuCL5;
	dkim=neutral header.d=vivo.com header.i=@vivo.com header.a=rsa-sha256 header.s=selector2 header.b=h3OV3GKB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-Id:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2xLPjLA4d96rWHeFiUlnyzIzFoW6S3sHJnzd2qBEWsQ=; b=Yziwp8bQ1ahuQNO9RhFhMMV9HK
	56/r48CYx9ngScU7RBWBBTCqaiQyvfkA5xZP0ftYwp3NvrIJ7qemlZXdqD5uYPMzN8IeBE9d6LwPP
	w4SPl8zhQW5skvzJBowP/mxYdX3/wF/fAKCRl8rugBH6tJ1UEAaEQy5pQjE5AexTXZ80=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xePJI-000000002Dh-2FE1;
	Fri, 18 Dec 2026 04:11:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zhangxin6308@vivo.com>) id 1xePJG-000000002DX-0iRd
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 04:11:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=MIME-Version:Content-Type:Content-Transfer-Encoding
 :Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8FhnsYWsh/F8J4jL4cqVux/IEjBFn+V+ykYBDyWJwxs=; b=OeQEYnL6N+49oA2euJNerSsyID
 YJ9DmvPze3QNuG4+E1ya35gGXEhyp19bKaIE4nVW/luvoZwMnEPR3+iJr4y6gnLXPIQPrSXHKpemX
 ee119wmNvcrvh1fb1IGoUDlg4qEDyqfVHZbB0C6weNMRYaDMTVGkBiAGaSAD8tx1iFsA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8FhnsYWsh/F8J4jL4cqVux/IEjBFn+V+ykYBDyWJwxs=; b=HrUAuCL5s+QKFAk2Lv8jQsYIPt
 xJhv5SSu2kSy1oqTayzdRC7Ub9yjhmzzvYVaEDKdXmEjo6CM/JlugnEX4z/4DZo35fTThN3ZBsWTD
 KhdgD5H9F9/YVsFqAcpi8BVOnDJ1o/fk2ZphDzmPnpFmRBmJ2PJ4H0x1CuSOQDxyI8Nw=;
Received: from mail-japaneastazon11013029.outbound.protection.outlook.com
 ([52.101.127.29] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xePJF-000000004MJ-1jJE
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 04:11:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S2CCOQTTBBKR6jAkKv1AEES9RAg/nAZVuPx0cG+PSwSvY9QJKK7Od9dcOC3mNVSJ5uJsp+DCMlkxY2YNXsWu8uLeMEbCkeaA081OvL6KXCu0Ama04Ec0p+tVgaDap84X1pM9RQBlWCtazxEbuPPQdCw/UAFJsPJCh9GbE2Cgx4hGkgm/oMoXyMiwJ8llNLv4bxqDSf6TXNhWRcOPO6hLpwYicnSb4TBdb5Btp1G9d9hTU/DxnUrRbTU8ZZVPmnxoOvgoSeLFtMG1KWO2XL5vI/PucQq/UjkH2rpkjry59Dwk0BwPIE3YAv5D9zKPsbRadNjYxlnrSjBYtwGnigjuUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8FhnsYWsh/F8J4jL4cqVux/IEjBFn+V+ykYBDyWJwxs=;
 b=xxdPglxtcEB+3NAYkIQLqyNgqRCmyXuTB7/mF3AvmW3NPF7fZn4K07A/lhfHfsKWfx3g2+YB33W7WiALyr1OxtYabUi9QKAPseSpCXU21cbGAUaD2bzhqs0NPbVQxzhxFtPBtvPz3UogoSQ+4VWJuvxxp7uio7cnqY8PjhGufiXbXUWWjnHjzYNm1+xJXc41dAQZB+Xl4UnMNcx7Lfsl5ZgSwe+Dn0jeYk3DG7fDnwtMvVhcNON000a+Yh2Oj776o0Dh8MAkA45mrVYCpoxwhoBTW7hUQmrHtE/CJa8qQr80dv6mTWes8CLF54Kka2ERBrs64o2d7q5oJ/z92eDC2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vivo.com; dmarc=pass action=none header.from=vivo.com;
 dkim=pass header.d=vivo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivo.com; s=selector2; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8FhnsYWsh/F8J4jL4cqVux/IEjBFn+V+ykYBDyWJwxs=;
 b=h3OV3GKBAiFum/elrz0iWtwFAR81AfMFoW3r4qjyyZKgUFNAcqrihjzjxVs2sqaLslUlbEjnGNfju+S9RbdilKFxTa3R6nUsAvGVEH39/8RxJ+Izd9Wj74tkcvQKSaJnGhadSEEZOmZpmhAGccsAbZwTuAL7YiB2hdWiHO2uuoEPmU558J0ImMKk0uqR+JSUumCYEohiNb1GfrTgv9ab8L/KkvtwAN494d19dAL6/Sg9pAu8aPU+lNRJYjRbAHiCcuYeIZnlyEuoDZbh4pM1RH4bZroQV8E8hQcCrEneBp8o+1g2U+PGHe2uo5WGFrS4PskewdhRLIQpgA1XrpgqHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vivo.com;
Received: from SI2PR06MB4284.apcprd06.prod.outlook.com (2603:1096:4:138::13)
 by JH0PR06MB6416.apcprd06.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:38:01 +0000
Received: from SI2PR06MB4284.apcprd06.prod.outlook.com
 ([fe80::3917:4d14:3b0e:c93c]) by SI2PR06MB4284.apcprd06.prod.outlook.com
 ([fe80::3917:4d14:3b0e:c93c%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:38:01 +0000
To: linux-f2fs-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 11:37:49 +0800
Message-Id: <20261218033749.15885-1-zhangxin6308@vivo.com>
X-Mailer: git-send-email 2.31.1.windows.1
X-ClientProxiedBy: SG2P153CA0023.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::10)
 To SI2PR06MB4284.apcprd06.prod.outlook.com
 (2603:1096:4:138::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SI2PR06MB4284:EE_|JH0PR06MB6416:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5a193c06-0803-463e-943d-d6263558648a
request-id: 052cb336-387c-4f9c-7f7a-08df5cb850e8
X-MS-Office365-Filtering-Correlation-Id: 052cb336-387c-4f9c-7f7a-08df5cb850e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|42112799006|23010399003|1800799024|52116014|376014|10067099003|261102123227099003|261009223027099003|261028144727099003|261021121427099003|261022115727099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|11063799006|38350700014|56012099006|6133799003|18002099003|43062017;
X-Microsoft-Antispam-Message-Info: gyk97iKpRYkowqcBmCzQnhDge5sw8ewJMUCWcj++pMChcATDjK2NBneeORVSVA2TSNLVxG++Y8CCi6AzrCpWztWYKdRtKj/8NLwsI0sJY1RNGxEJYYAvpO309t4UrDU38mNixTLzJdMgayOS7WkTxYHH6v6Tgo5iY8y+NTiWQxC+qwzJ33T2ZxD9AMZBkcjwYeMs1kh//mQLvRKd1yCfhXLfhpteCaFY/RpAXlSN9d/bIjkfe9MNOQf6yodo+Cyrk2suwmIfABhfa40YYTJbVj7WohE9QPv7eqjwPVLLgibn8J0VQypX+5u0RNU0iBNRE4NCGbhiSakxI2oM08JdAfmeoSL0Nuubmd6rPXtbwwn3QBfKKAwQ6ZfPxCqpYaYq6SF/4Kni5FawIkLskTo4gmRJ0Molt3yTM1J1gj08O6cIiD2G4daux4ej3s1aTcXCgcC4szxgBg9kL6uB5Edo+gpcoDEwMEbUfJSSoMvQpfNxjDxAKke0Ga7qA94vZBACTy+XhA7NVUugvAg/1loBvZRjUcyY64NFj7phZIKxyTR+HObVNaQmkBi5s/K67C8/mXRSVYUrKIfAzursCG1qF2d17tnJX7LE64AUQsAmgtEU2b4EhN80BEIj9qHqjxatJK1jaoIM3akhLT/hTesfvcRvLKV7rIt3Oz0Rks5gL6nS4vMFT2ZH4hdQfAmEqhzTu7P+rnl5io3EbR5asOjIEs19i1ynL8+R6TvvRvdX90zBi57J5thF0TC0/CjM0DlA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(42112799006)(23010399003)(1800799024)(52116014)(376014)(10067099003)(261102123227099003)(261009223027099003)(261028144727099003)(261021121427099003)(261022115727099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(11063799006)(38350700014)(56012099006)(6133799003)(18002099003)(43062017);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XktjNMouQ6Ux8C8rZqbjJZPU+WHO1vUEiy4dvRSfYwbRbq4CBgpiuoAHA2Dz?=
 =?us-ascii?Q?gaiVuj+iw9hE5FpEC5HEw4GCZvEqcckRkAbEcdXkx9gaAkyGnOqFBPVT7Z8a?=
 =?us-ascii?Q?Co6MtYpFtkGjv2HcOGR8nxqcrgOOqGgo+0NkNcn6N6+vmGiL1T/AhmgR8+0v?=
 =?us-ascii?Q?T4bbMs0dhLxbiRfAoMA86HBXiyrOkqktspoWupOs9HywTN1NuhfPe+TDzaTt?=
 =?us-ascii?Q?AnpVOlktL1Yt/Fn/5XvHsn9wj54fVR5cvgbcRF/0G9ruNJ1VWCt5MVX08m9c?=
 =?us-ascii?Q?h40e+FmiOrwnzvgg7aX5rboZ/lqX64aZ2sfCQzaMiwFXvswgVPIhNkpLxfY6?=
 =?us-ascii?Q?x4c9ih4+KOGHA/Twmd48bVp8IBzTWHMuwyt1tI2qIG0Ph5zJyROpMaXl2qRd?=
 =?us-ascii?Q?xmCLi8yR/gZ8pD++iYr9m3439ehyxAwhxHV/xC/t05dwir3YWxkkj+lS7jTm?=
 =?us-ascii?Q?RL4mhe2zpFADFeziAsUP+wGC/qQ1m3aB40S4vbV1zMEjN3rHLsbEsuGmdxA0?=
 =?us-ascii?Q?U2fO5LtN6D1EVF5eyarXOTQQjFwxlWEfLKEzb9dIhtP+GFfv48vsJATvpv+j?=
 =?us-ascii?Q?qcPyljCQb0nnesVQnQFnvzlBww7ZgM2HRS7RGhJbuMuA2CelcE1cMlQa2Uzp?=
 =?us-ascii?Q?MvcBbvFnAhfkoccyaK2neTW/WI9MiXANIok9cDkyl/VUlFYeQmxhZ5FuBHVw?=
 =?us-ascii?Q?2FFOzXu5UPuv5YHZKRFI3f7GN/QVX3hYjJTKEWoseCToHlkvhw7aCBEHwuO6?=
 =?us-ascii?Q?syVrI7N/MApaAqwADSxmF5DMwfv2GRl8U0aNncax31IOODEAdjGiEGm1V95e?=
 =?us-ascii?Q?hY/+R+T0QaSBzqRZalTLkfuFiZdX7u2TXtDa5NBZuUM6/MixhEQ96jZjO0sb?=
 =?us-ascii?Q?ezPmDNDYHNicqCIximXst41mZGJw4ycdCeTr+Hxkc44b175FbgVh0HZMbzmX?=
 =?us-ascii?Q?I/jsYTtmRZ+iQ4B34z8rPIpIa+SJ+cDHu/vjq09ny1+qY7+sx9of3j7sCUSu?=
 =?us-ascii?Q?QfVtVLeCeT0VarzIj4mXjZbd8UiXxbL8paybIoucQI1i/yVcB7GJ3Lnr6jA9?=
 =?us-ascii?Q?JLySYjTcw72CpDkXQBkygK+t7zuiIUQOEVEuSAXjPtieS70bBWyFZ+Qhqgu2?=
 =?us-ascii?Q?F774UI8Dg6sFQWQEVOhAbXNoDed/PgNN5Qt+VpGYcDTZwP1r1Vbx6BLU8+zr?=
 =?us-ascii?Q?RmFbNbFvxmqOEGoYN+F/hAG0idUjAvP4Jiyzq+Vh/T07kBZ96ZAggFFxglTN?=
 =?us-ascii?Q?oZ3Vlvk6gNQMap3Vu4fq8p77hLASUZuJvXzmztnH8GouXi5RmtuwGa0Kt7u7?=
 =?us-ascii?Q?iIecT0eL5JXfD/3naJNdibWcjdsHw+zCWEvD3R4CjwkO+7rBk6Fle6mm7//t?=
 =?us-ascii?Q?3LVfR9ZygksTwZ1hQ1CHfIdENV9cFkJEp4iLCIoPoFQ+eS1Uawy0k+zZerIO?=
 =?us-ascii?Q?gOofyfmzdzXB+0umf3afBbEFvCKrycFMktXQs9+C5DwinjerE6k5ig6LSNhM?=
 =?us-ascii?Q?g8VqQgV/ckH9VWcxoZbsCBd/eYJvbpOEkNpWWftTl/EoXqzlCpIC7uUCzmVR?=
 =?us-ascii?Q?/Wve9nWlyKCzZAD6P+xP/TnzE96jyJWqNS3/wcIO1RDcF5qYzADdvO+WMr1m?=
 =?us-ascii?Q?MY0GZnV4pRZUmajmxxwSBL1jaH2bPmX5oZVub3JeUtbRpC5ah6suQz2zD5Pr?=
 =?us-ascii?Q?How29TkiW+lNIoZ7p9FEVlXKTkvvPcVtC6hTR9n5fQf6sq/GQ0XM4yEW8FJB?=
 =?us-ascii?Q?aYZjTpeTTQ=3D=3D?=
X-OriginatorOrg: vivo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 052cb336-387c-4f9c-7f7a-08df5cb850e8
X-MS-Exchange-CrossTenant-AuthSource: SI2PR06MB4284.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:38:01.3364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 923e42dc-48d5-4cbe-b582-1a797a6412ed
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q87BJc6V1IhMA9owptqudfK7y5HDvkhnOkGb8RjoJNwceCMQS9qebSr+tNuAzwTthe4nvFN7/3cBZrPezoBWTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB6416
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xePJF-000000004MJ-1jJE
Subject: [f2fs-dev] [PATCH] fsck.f2fs: validate the nid before use
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: zhangxin1osc via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: zhangxin1osc <zhangxin6308@vivo.com>
Cc: zhangxin1osc <zhangxin6308@vivo.com>, Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIG9ycGhhbiBpbm9kZSBudW1iZXIgaXMgcmVhZCBmcm9tIHRoZSBvbi1kaXNrIG9ycGhhbiBi
bG9jaywgc28gaXQgY2FuCmJlIGNvcnJ1cHRlZC4gZnNja19jaGtfb3JwaGFuX25vZGUoKSBwYXNz
ZXMgaXQgdG8gZ2V0X25vZGVfaW5mbygpIGJlZm9yZQpJU19WQUxJRF9OSUQoKSBpcyBjaGVja2Vk
LCBhbmQgZ2V0X25vZGVfaW5mbygpIHVzZXMgdGhlIG5pZCB0byBpbmRleCB0aGUKTkFUIGNhY2hl
IGFuZCB0byBjb21wdXRlIHRoZSBOQVQgYmxvY2sgYWRkcmVzcy4gQSBjb3JydXB0ZWQgaW1hZ2Ug
Y2FuCnRoZXJlZm9yZSB0cmlnZ2VyIGFuIG91dC1vZi1ib3VuZHMgYWNjZXNzLgoKVmFsaWRhdGUg
dGhlIG5pZCBhZ2FpbnN0IHRoZSBOQVQgY2FwYWNpdHkgaW4gZ2V0X25vZGVfaW5mbygpIGJlZm9y
ZSB0aGUKY2FjaGUgbG9va3VwLCBhbmQgcmVqZWN0IGFuIGludmFsaWQgb3JwaGFuIGlubyBiZWZv
cmUgY2FsbGluZyBpdC4KClNpZ25lZC1vZmYtYnk6IHpoYW5neGluMW9zYyA8emhhbmd4aW42MzA4
QHZpdm8uY29tPgotLS0KIGZzY2svZnNjay5jICB8IDE2ICsrKysrKysrKysrKystLS0KIGZzY2sv
bW91bnQuYyB8IDE1ICsrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAyOCBpbnNlcnRp
b25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2ZzY2svZnNjay5jIGIvZnNjay9m
c2NrLmMKaW5kZXggNTZkNDc0NC4uOGQ1NmY5MyAxMDA2NDQKLS0tIGEvZnNjay9mc2NrLmMKKysr
IGIvZnNjay9mc2NrLmMKQEAgLTIyOTgsMTAgKzIyOTgsMjAgQEAgaW50IGZzY2tfY2hrX29ycGhh
bl9ub2RlKHN0cnVjdCBmMmZzX3NiX2luZm8gKnNiaSkKICAgICAgICAgICAgICAgICAgICAgICAg
Y2JjLmNoZWFkZXJfcGdvZnMgPSBDSEVBREVSX1BHT0ZTX05PTkU7CgogICAgICAgICAgICAgICAg
ICAgICAgICBpZiAoYy5wcmVlbl9tb2RlID09IFBSRUVOX01PREVfMSAmJiAhYy5maXhfb24pIHsK
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAvKiBpbm8gY29tZXMgZnJvbSB0aGUgb24t
ZGlzayBvcnBoYW4gYmxvY2s6IHZhbGlkYXRlCisgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICogaXQgYmVmb3JlIGluZGV4aW5nIHRoZSBOQVQgY2FjaGUgaW4gZ2V0X25vZGVfaW5mbygp
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICovCisgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgaWYgKCFJU19WQUxJRF9OSUQoc2JpLCBpbm8pKSB7CisgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBNU0coMCwgIlx0RXJyb3I6IGludmFsaWQgb3JwaGFu
IGlubyBbMHgleF1cbiIsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgaW5vKTsKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZyZWUob3Jw
aGFuX2Jsayk7CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmcmVlKG5l
d19ibGspOworICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1F
SU5WQUw7CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfQorCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgZ2V0X25vZGVfaW5mbyhzYmksIGlubywgJm5pKTsKLSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBpZiAoIUlTX1ZBTElEX05JRChzYmksIGlubykgfHwKLSAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICFmMmZzX2lzX3ZhbGlkX2Jsa2Fk
ZHIoc2JpLCBuaS5ibGtfYWRkciwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIERBVEFfR0VORVJJQykpIHsKKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBpZiAoIWYyZnNfaXNfdmFsaWRfYmxrYWRkcihzYmksIG5pLmJs
a19hZGRyLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIERBVEFfR0VORVJJQykpIHsKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGZyZWUob3JwaGFuX2Jsayk7CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBmcmVlKG5ld19ibGspOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgcmV0dXJuIC1FSU5WQUw7CmRpZmYgLS1naXQgYS9mc2NrL21vdW50LmMgYi9mc2Nr
L21vdW50LmMKaW5kZXggZjRkMTM2My4uMTAyODBmNCAxMDA2NDQKLS0tIGEvZnNjay9tb3VudC5j
CisrKyBiL2ZzY2svbW91bnQuYwpAQCAtMjYzOSw2ICsyNjM5LDIxIEBAIHZvaWQgZ2V0X25vZGVf
aW5mbyhzdHJ1Y3QgZjJmc19zYl9pbmZvICpzYmksIG5pZF90IG5pZCwgc3RydWN0IG5vZGVfaW5m
byAqbmkpCiAgICAgICAgc3RydWN0IGYyZnNfbmF0X2VudHJ5IHJhd19uYXQ7CgogICAgICAgIG5p
LT5uaWQgPSBuaWQ7CisgICAgICAgbmktPmlubyA9IDA7CisgICAgICAgbmktPmJsa19hZGRyID0g
TlVMTF9BRERSOworICAgICAgIG5pLT52ZXJzaW9uID0gMDsKKworICAgICAgIC8qCisgICAgICAg
ICogbmlkIG1heSBjb21lIGZyb20gb24tZGlzayBtZXRhZGF0YSAob3JwaGFuIGJsb2NrLCBTU0Es
IG5vZGUgZm9vdGVyKSwKKyAgICAgICAgKiBzbyByZWplY3QgYW55dGhpbmcgYmV5b25kIHRoZSBO
QVQgY2FwYWNpdHkgYmVmb3JlIGluZGV4aW5nIHRoZSBOQVQKKyAgICAgICAgKiBjYWNoZSBhcnJh
eSBvciBjb21wdXRpbmcgYSBOQVQgYmxvY2sgYWRkcmVzcy4KKyAgICAgICAgKi8KKyAgICAgICBp
ZiAobmlkID49IE5NX0koc2JpKS0+bWF4X25pZCkgeworICAgICAgICAgICAgICAgTVNHKDAsICJc
dEVycm9yOiBpbnZhbGlkIG5pZCBbMHgleF0gYmV5b25kIE5BVCBjYXBhY2l0eSAoJXUpXG4iLAor
ICAgICAgICAgICAgICAgICAgIG5pZCwgTk1fSShzYmkpLT5tYXhfbmlkKTsKKyAgICAgICAgICAg
ICAgIHJldHVybjsKKyAgICAgICB9CisKICAgICAgICBpZiAoYy5mdW5jID09IEZTQ0sgJiYgRjJG
U19GU0NLKHNiaSktPm5yX25hdF9lbnRyaWVzKSB7CiAgICAgICAgICAgICAgICBub2RlX2luZm9f
ZnJvbV9yYXdfbmF0KG5pLCAmKEYyRlNfRlNDSyhzYmkpLT5lbnRyaWVzW25pZF0pKTsKICAgICAg
ICAgICAgICAgIGlmIChuaS0+YmxrX2FkZHIpCi0tCjIuMzEuMS53aW5kb3dzLjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwrmnKzpgq7ku7blj4rlhbbpmYTku7blhoXlrrnlj6/o
g73lkKvmnInmnLrlr4blkowv5oiW6ZqQ56eB5L+h5oGv77yM5LuF5L6b5oyH5a6a5Liq5Lq65oiW
5py65p6E5L2/55So44CC6Iul5oKo6Z2e5Y+R5Lu25Lq65oyH5a6a5pS25Lu25Lq65oiW5YW25Luj
55CG5Lq677yM6K+35Yu/5L2/55So44CB5Lyg5pKt44CB5aSN5Yi25oiW5a2Y5YKo5q2k6YKu5Lu2
5LmL5Lu75L2V5YaF5a655oiW5YW26ZmE5Lu244CC5aaC5oKo6K+v5pS25pys6YKu5Lu277yM6K+3
5Y2z5Lul5Zue5aSN5oiW55S16K+d5pa55byP6YCa55+l5Y+R5Lu25Lq677yM5bm25bCG5Y6f5aeL
6YKu5Lu244CB6ZmE5Lu25Y+K5YW25omA5pyJ5aSN5pys5Yig6Zmk44CC6LCi6LCi44CCClRoZSBj
b250ZW50cyBvZiB0aGlzIG1lc3NhZ2UgYW5kIGFueSBhdHRhY2htZW50cyBtYXkgY29udGFpbiBj
b25maWRlbnRpYWwgYW5kL29yIHByaXZpbGVnZWQgaW5mb3JtYXRpb24gYW5kIGFyZSBpbnRlbmRl
ZCBleGNsdXNpdmVseSBmb3IgdGhlIGFkZHJlc3NlZShzKS4gSWYgeW91IGFyZSBub3QgdGhlIGlu
dGVuZGVkIHJlY2lwaWVudCBvZiB0aGlzIG1lc3NhZ2Ugb3IgdGhlaXIgYWdlbnQsIHBsZWFzZSBu
b3RlIHRoYXQgYW55IHVzZSwgZGlzc2VtaW5hdGlvbiwgY29weWluZywgb3Igc3RvcmFnZSBvZiB0
aGlzIG1lc3NhZ2Ugb3IgaXRzIGF0dGFjaG1lbnRzIGlzIG5vdCBhbGxvd2VkLiBJZiB5b3UgcmVj
ZWl2ZSB0aGlzIG1lc3NhZ2UgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdGhlIHNlbmRlciBieSBy
ZXBseSB0aGUgbWVzc2FnZSBvciBwaG9uZSBhbmQgZGVsZXRlIHRoaXMgbWVzc2FnZSwgYW55IGF0
dGFjaG1lbnRzIGFuZCBhbnkgY29waWVzIGltbWVkaWF0ZWx5LgpUaGFuayB5b3UKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRldmVs
IG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApodHRw
czovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRldmVs
Cg==
