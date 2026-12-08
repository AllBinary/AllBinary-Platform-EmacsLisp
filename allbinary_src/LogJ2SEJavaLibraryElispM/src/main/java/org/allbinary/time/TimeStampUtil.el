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
;;;; package org.allbinary.time

;ActualPlatform
(defclass TimeStampUtil (JObject)
  ((f_simpleDataFormat :initform nil)))

(defvar TimeStampUtil.jcell_instance :jnone)
(defun TimeStampUtil.jstatic_instance ()
  (when (eq TimeStampUtil.jcell_instance :jnone) (setq TimeStampUtil.jcell_instance nil) (setq TimeStampUtil.jcell_instance (TimeStampUtil.jnew_0)))
  TimeStampUtil.jcell_instance)
(defun TimeStampUtil.jset_instance (value) (setq TimeStampUtil.jcell_instance value))
(gv-define-simple-setter TimeStampUtil.jstatic_instance TimeStampUtil.jset_instance)

    
(defun TimeStampUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimeStampUtil.jstatic_instance)))))

    
(defun TimeStampUtil.jnew_0 ()
  (let ((this (make-instance 'TimeStampUtil)))
    (TimeStampUtil.jinit_0 this)
    this))

(defun TimeStampUtil.jinit_0 (this)
    (setf (slot-value this 'f_simpleDataFormat) (SimpleDateFormat.jnew_1 "yyyy-MM-dd HH:mm:ss.SSS"))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getAsString_0) (cl-defgeneric jm_getAsString_0 (this)))
(cl-defmethod jm_getAsString_0 ((this TimeStampUtil))
  (let (l_calendar l_date)
    (cl-block jreturn
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_date (jm_getTime_0 l_calendar))
        (cl-return-from jreturn (jm_format_1 (JR.lexicalField this 'f_simpleDataFormat) l_date)))))


(JR.classPackage "TimeStampUtil" "org.allbinary.time")

