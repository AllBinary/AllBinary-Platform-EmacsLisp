;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.system.hardware.components.linux

(defclass CpuInfo (JObject)
  ((f_name :initform nil)))

(defvar CpuInfo.jcell_PROCESSOR :jnone)
(defun CpuInfo.jstatic_PROCESSOR ()
  (when (eq CpuInfo.jcell_PROCESSOR :jnone) (setq CpuInfo.jcell_PROCESSOR nil) (setq CpuInfo.jcell_PROCESSOR (CpuInfo.jnew_1 "processor")))
  CpuInfo.jcell_PROCESSOR)
(defun CpuInfo.jset_PROCESSOR (value) (setq CpuInfo.jcell_PROCESSOR value))
(gv-define-simple-setter CpuInfo.jstatic_PROCESSOR CpuInfo.jset_PROCESSOR)

(defvar CpuInfo.jcell_VENDORID :jnone)
(defun CpuInfo.jstatic_VENDORID ()
  (when (eq CpuInfo.jcell_VENDORID :jnone) (setq CpuInfo.jcell_VENDORID nil) (setq CpuInfo.jcell_VENDORID (CpuInfo.jnew_1 "vendor_id")))
  CpuInfo.jcell_VENDORID)
(defun CpuInfo.jset_VENDORID (value) (setq CpuInfo.jcell_VENDORID value))
(gv-define-simple-setter CpuInfo.jstatic_VENDORID CpuInfo.jset_VENDORID)

(defvar CpuInfo.jcell_CPUFAMILY :jnone)
(defun CpuInfo.jstatic_CPUFAMILY ()
  (when (eq CpuInfo.jcell_CPUFAMILY :jnone) (setq CpuInfo.jcell_CPUFAMILY nil) (setq CpuInfo.jcell_CPUFAMILY (CpuInfo.jnew_1 "cpu family")))
  CpuInfo.jcell_CPUFAMILY)
(defun CpuInfo.jset_CPUFAMILY (value) (setq CpuInfo.jcell_CPUFAMILY value))
(gv-define-simple-setter CpuInfo.jstatic_CPUFAMILY CpuInfo.jset_CPUFAMILY)

(defvar CpuInfo.jcell_MODEL :jnone)
(defun CpuInfo.jstatic_MODEL ()
  (when (eq CpuInfo.jcell_MODEL :jnone) (setq CpuInfo.jcell_MODEL nil) (setq CpuInfo.jcell_MODEL (CpuInfo.jnew_1 "model")))
  CpuInfo.jcell_MODEL)
(defun CpuInfo.jset_MODEL (value) (setq CpuInfo.jcell_MODEL value))
(gv-define-simple-setter CpuInfo.jstatic_MODEL CpuInfo.jset_MODEL)

(defvar CpuInfo.jcell_MODELNAME :jnone)
(defun CpuInfo.jstatic_MODELNAME ()
  (when (eq CpuInfo.jcell_MODELNAME :jnone) (setq CpuInfo.jcell_MODELNAME nil) (setq CpuInfo.jcell_MODELNAME (CpuInfo.jnew_1 "model name")))
  CpuInfo.jcell_MODELNAME)
(defun CpuInfo.jset_MODELNAME (value) (setq CpuInfo.jcell_MODELNAME value))
(gv-define-simple-setter CpuInfo.jstatic_MODELNAME CpuInfo.jset_MODELNAME)

(defvar CpuInfo.jcell_STEPPING :jnone)
(defun CpuInfo.jstatic_STEPPING ()
  (when (eq CpuInfo.jcell_STEPPING :jnone) (setq CpuInfo.jcell_STEPPING nil) (setq CpuInfo.jcell_STEPPING (CpuInfo.jnew_1 "stepping")))
  CpuInfo.jcell_STEPPING)
(defun CpuInfo.jset_STEPPING (value) (setq CpuInfo.jcell_STEPPING value))
(gv-define-simple-setter CpuInfo.jstatic_STEPPING CpuInfo.jset_STEPPING)

(defvar CpuInfo.jcell_CPUMHZ :jnone)
(defun CpuInfo.jstatic_CPUMHZ ()
  (when (eq CpuInfo.jcell_CPUMHZ :jnone) (setq CpuInfo.jcell_CPUMHZ nil) (setq CpuInfo.jcell_CPUMHZ (CpuInfo.jnew_1 "cpu MHz")))
  CpuInfo.jcell_CPUMHZ)
(defun CpuInfo.jset_CPUMHZ (value) (setq CpuInfo.jcell_CPUMHZ value))
(gv-define-simple-setter CpuInfo.jstatic_CPUMHZ CpuInfo.jset_CPUMHZ)

(defvar CpuInfo.jcell_CACHESIZE :jnone)
(defun CpuInfo.jstatic_CACHESIZE ()
  (when (eq CpuInfo.jcell_CACHESIZE :jnone) (setq CpuInfo.jcell_CACHESIZE nil) (setq CpuInfo.jcell_CACHESIZE (CpuInfo.jnew_1 "cache size")))
  CpuInfo.jcell_CACHESIZE)
(defun CpuInfo.jset_CACHESIZE (value) (setq CpuInfo.jcell_CACHESIZE value))
(gv-define-simple-setter CpuInfo.jstatic_CACHESIZE CpuInfo.jset_CACHESIZE)

(defvar CpuInfo.jcell_FDIVBUG :jnone)
(defun CpuInfo.jstatic_FDIVBUG ()
  (when (eq CpuInfo.jcell_FDIVBUG :jnone) (setq CpuInfo.jcell_FDIVBUG nil) (setq CpuInfo.jcell_FDIVBUG (CpuInfo.jnew_1 "fdiv_bug")))
  CpuInfo.jcell_FDIVBUG)
(defun CpuInfo.jset_FDIVBUG (value) (setq CpuInfo.jcell_FDIVBUG value))
(gv-define-simple-setter CpuInfo.jstatic_FDIVBUG CpuInfo.jset_FDIVBUG)

(defvar CpuInfo.jcell_HLTBUG :jnone)
(defun CpuInfo.jstatic_HLTBUG ()
  (when (eq CpuInfo.jcell_HLTBUG :jnone) (setq CpuInfo.jcell_HLTBUG nil) (setq CpuInfo.jcell_HLTBUG (CpuInfo.jnew_1 "hlt_bug")))
  CpuInfo.jcell_HLTBUG)
(defun CpuInfo.jset_HLTBUG (value) (setq CpuInfo.jcell_HLTBUG value))
(gv-define-simple-setter CpuInfo.jstatic_HLTBUG CpuInfo.jset_HLTBUG)

(defvar CpuInfo.jcell_F00FBUG :jnone)
(defun CpuInfo.jstatic_F00FBUG ()
  (when (eq CpuInfo.jcell_F00FBUG :jnone) (setq CpuInfo.jcell_F00FBUG nil) (setq CpuInfo.jcell_F00FBUG (CpuInfo.jnew_1 "f00f_bug")))
  CpuInfo.jcell_F00FBUG)
(defun CpuInfo.jset_F00FBUG (value) (setq CpuInfo.jcell_F00FBUG value))
(gv-define-simple-setter CpuInfo.jstatic_F00FBUG CpuInfo.jset_F00FBUG)

(defvar CpuInfo.jcell_COMABUG :jnone)
(defun CpuInfo.jstatic_COMABUG ()
  (when (eq CpuInfo.jcell_COMABUG :jnone) (setq CpuInfo.jcell_COMABUG nil) (setq CpuInfo.jcell_COMABUG (CpuInfo.jnew_1 "coma_bug")))
  CpuInfo.jcell_COMABUG)
(defun CpuInfo.jset_COMABUG (value) (setq CpuInfo.jcell_COMABUG value))
(gv-define-simple-setter CpuInfo.jstatic_COMABUG CpuInfo.jset_COMABUG)

(defvar CpuInfo.jcell_FPU :jnone)
(defun CpuInfo.jstatic_FPU ()
  (when (eq CpuInfo.jcell_FPU :jnone) (setq CpuInfo.jcell_FPU nil) (setq CpuInfo.jcell_FPU (CpuInfo.jnew_1 "fpu")))
  CpuInfo.jcell_FPU)
(defun CpuInfo.jset_FPU (value) (setq CpuInfo.jcell_FPU value))
(gv-define-simple-setter CpuInfo.jstatic_FPU CpuInfo.jset_FPU)

(defvar CpuInfo.jcell_FPUEXCEPTION :jnone)
(defun CpuInfo.jstatic_FPUEXCEPTION ()
  (when (eq CpuInfo.jcell_FPUEXCEPTION :jnone) (setq CpuInfo.jcell_FPUEXCEPTION nil) (setq CpuInfo.jcell_FPUEXCEPTION (CpuInfo.jnew_1 "fpu_exception")))
  CpuInfo.jcell_FPUEXCEPTION)
(defun CpuInfo.jset_FPUEXCEPTION (value) (setq CpuInfo.jcell_FPUEXCEPTION value))
(gv-define-simple-setter CpuInfo.jstatic_FPUEXCEPTION CpuInfo.jset_FPUEXCEPTION)

(defvar CpuInfo.jcell_CPUIDLEVEL :jnone)
(defun CpuInfo.jstatic_CPUIDLEVEL ()
  (when (eq CpuInfo.jcell_CPUIDLEVEL :jnone) (setq CpuInfo.jcell_CPUIDLEVEL nil) (setq CpuInfo.jcell_CPUIDLEVEL (CpuInfo.jnew_1 "cache size")))
  CpuInfo.jcell_CPUIDLEVEL)
(defun CpuInfo.jset_CPUIDLEVEL (value) (setq CpuInfo.jcell_CPUIDLEVEL value))
(gv-define-simple-setter CpuInfo.jstatic_CPUIDLEVEL CpuInfo.jset_CPUIDLEVEL)

(defvar CpuInfo.jcell_WP :jnone)
(defun CpuInfo.jstatic_WP ()
  (when (eq CpuInfo.jcell_WP :jnone) (setq CpuInfo.jcell_WP nil) (setq CpuInfo.jcell_WP (CpuInfo.jnew_1 "yes")))
  CpuInfo.jcell_WP)
(defun CpuInfo.jset_WP (value) (setq CpuInfo.jcell_WP value))
(gv-define-simple-setter CpuInfo.jstatic_WP CpuInfo.jset_WP)

(defvar CpuInfo.jcell_FLAGS :jnone)
(defun CpuInfo.jstatic_FLAGS ()
  (when (eq CpuInfo.jcell_FLAGS :jnone) (setq CpuInfo.jcell_FLAGS nil) (setq CpuInfo.jcell_FLAGS (CpuInfo.jnew_1 "flags")))
  CpuInfo.jcell_FLAGS)
(defun CpuInfo.jset_FLAGS (value) (setq CpuInfo.jcell_FLAGS value))
(gv-define-simple-setter CpuInfo.jstatic_FLAGS CpuInfo.jset_FLAGS)

(defvar CpuInfo.jcell_BOGOMIPS :jnone)
(defun CpuInfo.jstatic_BOGOMIPS ()
  (when (eq CpuInfo.jcell_BOGOMIPS :jnone) (setq CpuInfo.jcell_BOGOMIPS nil) (setq CpuInfo.jcell_BOGOMIPS (CpuInfo.jnew_1 "bogomips")))
  CpuInfo.jcell_BOGOMIPS)
(defun CpuInfo.jset_BOGOMIPS (value) (setq CpuInfo.jcell_BOGOMIPS value))
(gv-define-simple-setter CpuInfo.jstatic_BOGOMIPS CpuInfo.jset_BOGOMIPS)

    
(defun CpuInfo.jnew_1 (l_name)
  (let ((this (make-instance 'CpuInfo)))
    (CpuInfo.jinit_1 this l_name)
    this))

(defun CpuInfo.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CpuInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "CpuInfo" "org.allbinary.logic.system.hardware.components.linux")

