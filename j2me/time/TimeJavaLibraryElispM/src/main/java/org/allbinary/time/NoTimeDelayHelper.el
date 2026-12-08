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

(defclass NoTimeDelayHelper (TimeDelayHelper)
  ())

(defvar NoTimeDelayHelper.jcell_SINGLETON :jnone)
(defun NoTimeDelayHelper.jstatic_SINGLETON ()
  (when (eq NoTimeDelayHelper.jcell_SINGLETON :jnone) (setq NoTimeDelayHelper.jcell_SINGLETON nil) (setq NoTimeDelayHelper.jcell_SINGLETON (NoTimeDelayHelper.jnew_0)))
  NoTimeDelayHelper.jcell_SINGLETON)
(defun NoTimeDelayHelper.jset_SINGLETON (value) (setq NoTimeDelayHelper.jcell_SINGLETON value))
(gv-define-simple-setter NoTimeDelayHelper.jstatic_SINGLETON NoTimeDelayHelper.jset_SINGLETON)

    
(defun NoTimeDelayHelper.jnew_0 ()
  (let ((this (make-instance 'NoTimeDelayHelper)))
    (NoTimeDelayHelper.jinit_0 this)
    this))

(defun NoTimeDelayHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TimeDelayHelper" 1 this 0) nil)))
  this)

    
(unless (fboundp 'jm_isTimeTNT_0) (cl-defgeneric jm_isTimeTNT_0 (this)))
(cl-defmethod jm_isTimeTNT_0 ((this NoTimeDelayHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isTimeSinceTNT_1) (cl-defgeneric jm_isTimeSinceTNT_1 (this p1)))
(cl-defmethod jm_isTimeSinceTNT_1 ((this NoTimeDelayHelper) l_delay)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isTime_1) (cl-defgeneric jm_isTime_1 (this p1)))
(cl-defmethod jm_isTime_1 ((this NoTimeDelayHelper) l_currentTime)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isTimeSince_2) (cl-defgeneric jm_isTimeSince_2 (this p1 p2)))
(cl-defmethod jm_isTimeSince_2 ((this NoTimeDelayHelper) l_delay l_currentTime)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "NoTimeDelayHelper" "TimeDelayHelper")


(JR.classPackage "NoTimeDelayHelper" "org.allbinary.time")

