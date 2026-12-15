Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31215606A31D
	for <intel-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ht8d+iv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B834310E08E;
	Tue, 15 Dec 2026 08:57:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E668C10E08E
 for <intel-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797325070; x=1828861070;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=QXLV6LZxejaK7WOnylQFUrYhWWMhr7+BxaKbCwhGJw0=;
 b=ht8d+iv2JpEKbpVYPd0+sHBby8JCRGSKVyp0+MCNrKl2yYNUlyWxGsCx
 W3jtTwc4N0iPM7/QiWvz/HjpoWyXwtykSTwVqrOKYqjin6ULpHsEByfoJ
 X6+5aW8hD/CMy40sF0NWBGS8LJ1e7zx+2oDJFj7EDAXm15sfptuLZPMFp
 BpstoufNJDEtlRw+zm5us27OaflBvC/LsxYCkp6OrYTy/IrL5zsouL95m
 M90pS8KqL47N/xrssxR8QkBNdXtPnL5hl3ZCjlgC/zQe8O49n9QouGxgD
 C8RfUOasejeEDn7A6N4dzzq1UQcUByd83XnKHCcZI1EN5qisZvHoE6L/3 w==;
X-CSE-ConnectionGUID: gs6AlhPFTWOA4PjlXunqLA==
X-CSE-MsgGUID: pr0qWC/eQPO+nm9103ebvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6224113"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6224113"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:57:49 -0800
X-CSE-ConnectionGUID: NwCDKLw6QrW9ZVmRxFt1fg==
X-CSE-MsgGUID: xLj3wqHXSQac8xV47tl8yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18656768"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:57:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:57:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:57:49 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.40) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:57:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n+y1L2kXV6rEZ+C+raMipnWUtcP/xNYG/R0vac04ZOMM3ZwyDzlTfuKt3oP9jdyKbyW7psXhr0jZZmB7QeaCmQpnPz6pRJp62kMoftms21+8HBUB4kCKEoEsKRWYQ7KZun6pfNecGryyX/pzbSeSuk9Ms533rhGnHkRyPQI4gnXF++qdA3JYg8QKHlcPrRgxecidNitA2EBPmfh4RuwzP1NAXaiP8aDobVd7h24fE+etQoHT45Nns0gFZ8B15aY32wBVmfFi2dnpSIGGbAwVsN7CeS0mz4ihDg4uhitVExKYlVDEuV7lurajouXCbS3MGskgNagbjJXKrfmRWvL6sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QXLV6LZxejaK7WOnylQFUrYhWWMhr7+BxaKbCwhGJw0=;
 b=TURUo6pSMvPmL3F9rQU5iUeOn9xdiZ2xQHY7dwRsibXtk+wKHFADNmD3NAItsoWviWGnevHfiZ+0vqQ0EnIa4r4eAt1GwpuwE3gtOx/NNmdTQKBUiIld4jXVvVeDu+iqOQQVpZhvxenur3HLuBDDwmsDO9ZEIO9DcowWekZee+1EUtHkBXnzkZMjlMmH/kywWAQbmMQIsYnqUrfH3OpYocQeanI3nrlb9NlQMEMrmqhX54rt2ck61fg4MlRUKCncxcubA/x5/+PAPENFgbc2KeOtsWl0uVCdZxcYPpzLecTrHAECR+J5ljxVhfo7ofj1zPmO1IwaJ1rGXrvo8SODIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CC6PR11MB964443.namprd11.prod.outlook.com (2603:10b6:170:20b::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 08:57:42 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 08:57:42 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 09:58:01 +0100
Message-Id: <DNL6KFQFM3Z9.1XYYT9IE0CQ52@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <andi.shyti@linux.intel.com>,
 <krzysztof.karas@intel.com>, <krzysztof.niemiec@intel.com>,
 <jani.nikula@intel.com>, <janusz.krzysztofik@linux.intel.com>
Subject: Re: [RFC PATCH v3 17/25] drm/i915/gvt: Convert wait_for_atomic() to
 poll_timeout_us_atomic()
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Zhenyu Wang <zhenyuw.linux@gmail.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>
X-Mailer: aerc 0.22.1
References: <cover.1796722009.git.sebastian.brzezinka@intel.com>
 <b5162e8ae2422439a9c93de51340c72c2b9a4c49.1796722009.git.sebastian.brzezinka@intel.com>
 <ayCvLNCHSavsJLSz@dell-wzy>
In-Reply-To: <ayCvLNCHSavsJLSz@dell-wzy>
X-ClientProxiedBy: VIVP296CA0041.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::6) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CC6PR11MB964443:EE_
X-MS-Office365-Filtering-Correlation-Id: 88bd85e4-c5f9-46f4-3a8f-08df5a897a56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Kxq7N1In22yVrbcZI9Qw2BMHXIaY7KaLC3PxHZtxshzzlT/hQH9/X8ZIeH3DzOmVyuiH+KyBK34zkQf83QuF6pdHsZfZ+QsrXKxZ5f3Mu/5p1Z34+QMziByb17jSWRZbY7GOU5uS5CSZmhCi1MAwbklpUeJo6kQTyYVOj86Nxh3eqK9tw6mpIgxTmCn3Fh4tNic/06Ps+hR0Da2qMz0MYVnr3+HjlRhK+ablPeGOvTByxvX2z6ptC91hw8YzU6SwDCpwRV9m0bncMPvUaF6aU1ck7ZXJrmDaqrDuFoz2nEzbhtFHzO4Ug9Dwf1FVk8BKSR4QDQjBBN+8ET0Qz6xvmiMDQFpgrXZf6W1/iHri4qF4vVU88PR306dcIj3gdzSSDHedISkhOl8B63qkMLHWmMm2jjyYvypYlMc7Lf7B71UcRLPDP7z3V8fAIWt1hiaiC5tO0lALXgHtHG3QopXqhwjUoPR7L3uNFTj2dJStFXwxLI3BsCPSaY8Mp9hEqRoAB9J5TLp9fPRuf59mwBDgabezmuxZ7I5qCbYmAytBpZWA+6oiG6ZaTGO3COuRNiZxjMB78p1Fq54f0lldbrlOp6I1PXRaHEXWk9MgG/jEWFLyv9KT/3qqmTZv+r5TOCZzS7iQUNMnrMRCKnXecBdeJLs0nq40uj9v8CTMv7DfRRY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dFJud1dUZkxsalE3cEN5VnJmVnpOOW1PR2o3Q2hiWk92VS9lTnVnWGlJMHF3?=
 =?utf-8?B?TzF3YUtLUXY1TGU1UEZ0eFQrSnBnU2R0V09GUGtRbXpBTFRmaWRsRDBnaUMx?=
 =?utf-8?B?Q1JxaFVCMVRoWVU4ZlczQlYvcFV1bHJPVDg5VlhOcURUWVpYdEpydTF4M254?=
 =?utf-8?B?WVhTZ1Q4eS8xMDU5enFDaVRDaDJzUWt1bS9wbXhhZjRYMDZjVzBXUTBZcUI4?=
 =?utf-8?B?ZEZ1VDNHQldvZFB3emNKRGZBN0s5K2cxU0svTE4ramZBTmR6d1JBYzlBQkUr?=
 =?utf-8?B?dmloZVZGTVJVb3hlbUNPS1FObDlMRmhYS1Ezb3NOdmE1NWxXclg5b1pVKzg1?=
 =?utf-8?B?SktnZ0VBc0c3a0lVdlo1czhhMEo5TllpeWlYaDZFMzVjSk4zSkc4dG5VUGtP?=
 =?utf-8?B?SUx0WlFJcFVxb0Z1b1dtYXhQcHQrQ0o3MS9KY2Q1bElheWs5YXd1a0IxU29v?=
 =?utf-8?B?ZGlwbVZmRHN4ZlU3bVl5OUpVWmNsbS9uV3ZGTDlkUmY5dnV2bzZqMENaZG8r?=
 =?utf-8?B?ZHY0UjQzSnpjM0pYZ1VMaHMrU0FQcFVFMGgwZjI3UVlVaWo3QzVwTVhaQ1Jj?=
 =?utf-8?B?ZkdKWE1EOEpFdEVndGxReDBHSXUwdmx1RjQ4UEx6TVhoajRCM01vVlRGRDZv?=
 =?utf-8?B?THFBampNSEtVTnIrdFlveTZHMWlXYWIwczlZNDlldWFHcTNUZ2JYTEh1Rms2?=
 =?utf-8?B?RGwxaUt2cng3SFBzMXZtWStNZlg5ZzVlMFlzN0xuemx6a2U1SURzUUtJN2tu?=
 =?utf-8?B?SWtQWG54VTJrZ2pyeE5TRC9ncVZwYnNVOFUvTGVMME1Xc3IvVy9uUVRwRldp?=
 =?utf-8?B?akUyYXY0RTFHeWxaaHZiU1JSY2I1ZHNsMmdocWs4cTM4b0pQMWdubU0xenlK?=
 =?utf-8?B?ZnBIUFpJbFFtajhld3hTSWxyWDhQVjFZaTNEL3oxV3lpNEdrQVNBRG4zQkYw?=
 =?utf-8?B?d09lb1BYZ2lFS0ZmQTdIZFZDL3MydmlycWhMcFNGN3dOa3EwemlBWXp2amlr?=
 =?utf-8?B?OEhuTDlsL3VaUU5EbWdvTzV5TW1idGtTNGExeERXTEJBMzROOFF2TzUybis2?=
 =?utf-8?B?c0hEcmhIaDRlSzA2YWFJQitUaXpmRUorbXo5SCsyVllhTWltcDdieG02dVlK?=
 =?utf-8?B?K2hpaW4wNGRSNTdwd0V2MzVmdG9SKys5eERoZHI2MFZvZjdST1NJNVo1U1Bq?=
 =?utf-8?B?UTJZcEtYSVZjaHRDOFpxbXFvZ1J3QTJTVU9aYllDYy83blgySWNZVXpod3Fx?=
 =?utf-8?B?NW9DTDllS2xEWU1UQVdxdC9RdVFROEg4NktPTFRDM1A4NWdYV0ZNTWd2ZERC?=
 =?utf-8?B?elVpRzh5RUNmUTFKczJTZ0pwQ2x1SFh6ai9RYWEvY005ZG1QUkMvMzVZYTVZ?=
 =?utf-8?B?cVJsTzBEMVc0MTJOT2ZQdE85VE9mcWxLeEhWb040UjdleFdyN2cyTkNXQk9z?=
 =?utf-8?B?bDZURGdMUEpYNHc5YmZCd1NEYUwvUW1XeUFwRjlLOHRGaE9veFczV3hjWkND?=
 =?utf-8?B?cENwbktlalppSFJnZTBzSU1CNDlKd3FSU2tFbXc2b0p6T1k0Y0ZDck9pTUxT?=
 =?utf-8?B?aU50amhBZllMZTh4WFl4MWZnU1dCYkRTaFFBdVd2Qnp0L2JVUDEwc2FEckMv?=
 =?utf-8?B?RFB4WlJCU1lJeis3b1RpWnVVeGtKYmwwR1JLRkRadW1YeG5jZUYwTUhXOGZj?=
 =?utf-8?B?M3NuRUxvVjk5R2VRVTMzVFJLU3ZVdXFTenJMd25CRUFxS1BpVlEvdVpkOXMv?=
 =?utf-8?B?T1JMQ1Y5bFA1ZW5FdCs0WXVLYXFnVzMrWGJ1amFIQVA0b2RtNWxCTE92Wko5?=
 =?utf-8?B?Z29Id3d2Uk4rMTloUXlqYmw5ZkgybUQrQmFEMlpZSnZyNHNFYVVlSWZNbHk1?=
 =?utf-8?B?OXoyVW9IbnFaSThWazI4blYydTBxMDhOb2VBelJmbEdYVnZ4Wi91NUYzVVVV?=
 =?utf-8?B?ZTFOMUZrYUtkZlJDaTBHc2RKU21QTzdxZWUyK1JLRS9FY04vdFZyeWRzZWN2?=
 =?utf-8?B?SGZtWVZ1ZC9rdUtNanc1S2U3NGNVcUkzbDZHZFllTFpkNm9UNVBnZ09mZnh5?=
 =?utf-8?B?bEZ3M1ZibHhnU2VQVmlWOHFEZ3ZBRVd1UHBrSHJwNm1FcUpUKy9BeHlDUHhs?=
 =?utf-8?B?ckRWSVh3UStIWjdGamxYMkwwczlYTExJWWlDSTVlN3FGYVBaRmlCbzNLa3lx?=
 =?utf-8?B?MUVSQjdSZGxaTWxZRjJPYjBJaWhlZm9RWTlTSjdTYUlCV2t0RDhPOS9GM3Rn?=
 =?utf-8?B?c3JiNDhwSEQvTC9CeHlQRUl2TlNEZmljRWhTZjcyOSs1WjdENXpPY2RWRlFh?=
 =?utf-8?B?WXhIcFU2RXJRQVdtSm9HTWdGbG04ZUtQNEZYRXBpYVFSMXRDNXhrM2g5UFpV?=
 =?utf-8?Q?atqxA6iHKFt4oJLc=3D?=
X-Exchange-RoutingPolicyChecked: fsnB7flswJ9aCDsQldxSQ+qTskGcWcoCWnQIm3J+XMjX93MEcdRkwE0bge4+5H8vvLFAYvnsdNPyH5OfO+VIIuX7YJ7t9iuozpzouZsG7y8Jow5vlVZZRncTkNXEdd6V7WpRx4OdaZhNFRH3z1D2wqAaiLCop2BM4Hi432cv0h8jQanz0LNRkeWlXZOsuR2GbcPeyTwOiUdHd339y8Fehg1tIjmBBrJJbsK/y8s1CqR2b/5cwMrt1gYMr8/6HXH2sIN3ch52ikPAgk8UxddasiMxbSyEQK/OroF6xQjb7a0oJRYA6eQ+nApehkwDGw5Of/blgQs+2q8ZLukY0GT9Gg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 88bd85e4-c5f9-46f4-3a8f-08df5a897a56
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:57:42.0193 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZiOkkgqUqbmHbHkID4QNJajqiaqVJZRibqLI/oQ/qyPwg9ja3udmKvre0j4W3XXn3TxJqub4QP4VcsHTV225BikBpYsofLX0vboDvVRngVA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR11MB964443
X-OriginatorOrg: intel.com
X-BeenThere: intel-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel graphics driver community testing & development
 <intel-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-gfx>
List-Post: <mailto:intel-gfx@lists.freedesktop.org>
List-Help: <mailto:intel-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-gfx>,
 <mailto:intel-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue Dec 15, 2026 at 4:08 AM CET, Zhenyu Wang wrote:
> On Tue, Dec 08, 2026 at 12:58:33PM +0100, Sebastian Brzezinka wrote:
>> Convert the wait_for_atomic() in handle_tlb_pending_event() to
>> poll_timeout_us_atomic().
>>=20
>> poll_timeout_us_atomic() has no clock and only charges its udelay()
>> against the timeout, so use a 1us delay. The MMIO read in each poll is
>> not counted, so a wait that times out can last longer than 50 ms.
>>
>
> hmm, yeah, I didn't realize i915's wait_for_atomic really not counts
> that...so is this to prepare to abandon i915 wait? I think this change
> is fine.
The last patch removes the whole file, so the i915 wait should go away
with it. thanks for the review

--=20
Best regards,
Sebastian

