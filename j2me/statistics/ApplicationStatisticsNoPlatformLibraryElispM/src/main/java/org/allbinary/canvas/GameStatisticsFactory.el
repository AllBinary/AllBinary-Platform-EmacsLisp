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
;;;; package org.allbinary.canvas

;NoPlatform
(defclass GameStatisticsFactory (BaseGameStatistics)
  ())

(defvar GameStatisticsFactory.jcell_instance :jnone)
(defun GameStatisticsFactory.jstatic_instance ()
  (when (eq GameStatisticsFactory.jcell_instance :jnone) (setq GameStatisticsFactory.jcell_instance nil) (setq GameStatisticsFactory.jcell_instance (GameStatisticsFactory.jnew_0)))
  GameStatisticsFactory.jcell_instance)
(defun GameStatisticsFactory.jset_instance (value) (setq GameStatisticsFactory.jcell_instance value))
(gv-define-simple-setter GameStatisticsFactory.jstatic_instance GameStatisticsFactory.jset_instance)

(defun GameStatisticsFactory.jnew_0 ()
  (let ((this (make-instance 'GameStatisticsFactory)))
    (GameStatisticsFactory.jinit_0 this)
    this))

(defun GameStatisticsFactory.jinit_0 (this)
  (JR.superInit "BaseGameStatistics" 0 this)
  this)

    
(defun GameStatisticsFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameStatisticsFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GameStatisticsFactory) l_string)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameStatisticsFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "GameStatisticsFactory" "BaseGameStatistics")


(JR.classPackage "GameStatisticsFactory" "org.allbinary.canvas")

