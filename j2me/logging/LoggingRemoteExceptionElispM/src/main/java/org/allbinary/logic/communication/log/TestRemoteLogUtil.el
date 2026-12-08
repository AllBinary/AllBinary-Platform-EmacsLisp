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
;;;; package org.allbinary.logic.communication.log

(defclass TestRemoteLogUtil (JObject)
  ())

(defvar TestRemoteLogUtil.jcell_PATH :jnone)
(defun TestRemoteLogUtil.jstatic_PATH ()
  (when (eq TestRemoteLogUtil.jcell_PATH :jnone) (setq TestRemoteLogUtil.jcell_PATH nil) (setq TestRemoteLogUtil.jcell_PATH (JR.unescape "G:\\\\mnt\\\\bc\\\\mydev\\\\work\\\\allbinary_src\\\\licensing\\\\data\\\\")))
  TestRemoteLogUtil.jcell_PATH)
(defun TestRemoteLogUtil.jset_PATH (value) (setq TestRemoteLogUtil.jcell_PATH value))
(gv-define-simple-setter TestRemoteLogUtil.jstatic_PATH TestRemoteLogUtil.jset_PATH)

    
(defun TestRemoteLogUtil.jnew_0 ()
  (let ((this (make-instance 'TestRemoteLogUtil)))
    (TestRemoteLogUtil.jinit_0 this)
    this))

(defun TestRemoteLogUtil.jinit_0 (this)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (jm_init_2 (Globals.jm_getInstance_0) (jm_getClassLoader_0 (JR.className this)) (TestRemoteLogUtil.jstatic_PATH))
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "Test" "TestClass" (JR.newException "Exception" "Pretend Exception"))))
  this)

    
(defun TestRemoteLogUtil.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (TestRemoteLogUtil.jnew_0))))


(JR.classPackage "TestRemoteLogUtil" "org.allbinary.logic.communication.log")

