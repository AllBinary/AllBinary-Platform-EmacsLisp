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
;;;; package org.allbinary.game.midlet

(defclass LicenseLevelUtil (JObject)
  ())

(defvar LicenseLevelUtil.jcell_instance :jnone)
(defun LicenseLevelUtil.jstatic_instance ()
  (when (eq LicenseLevelUtil.jcell_instance :jnone) (setq LicenseLevelUtil.jcell_instance nil) (setq LicenseLevelUtil.jcell_instance (LicenseLevelUtil.jnew_0)))
  LicenseLevelUtil.jcell_instance)
(defun LicenseLevelUtil.jset_instance (value) (setq LicenseLevelUtil.jcell_instance value))
(gv-define-simple-setter LicenseLevelUtil.jstatic_instance LicenseLevelUtil.jset_instance)

(defun LicenseLevelUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseLevelUtil)))
    (LicenseLevelUtil.jinit_0 this)
    this))

(defun LicenseLevelUtil.jinit_0 (this)
  this)

    
(defun LicenseLevelUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseLevelUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getMaxLevel_2) (cl-defgeneric jm_getMaxLevel_2 (this p1 p2)))
(cl-defmethod jm_getMaxLevel_2 ((this LicenseLevelUtil) l_maxLevel l_demoLevel)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_demoLevel))))


(JR.classPackage "LicenseLevelUtil" "org.allbinary.game.midlet")

