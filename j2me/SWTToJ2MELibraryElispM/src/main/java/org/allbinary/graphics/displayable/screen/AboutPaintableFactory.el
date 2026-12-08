;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2022 AllBinary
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
;;;; package org.allbinary.graphics.displayable.screen

(defclass AboutPaintableFactory (JObject)
  ((f_paintableArray :initform nil)))

(defvar AboutPaintableFactory.jcell_instance :jnone)
(defun AboutPaintableFactory.jstatic_instance ()
  (when (eq AboutPaintableFactory.jcell_instance :jnone) (setq AboutPaintableFactory.jcell_instance nil) (setq AboutPaintableFactory.jcell_instance (AboutPaintableFactory.jnew_0)))
  AboutPaintableFactory.jcell_instance)
(defun AboutPaintableFactory.jset_instance (value) (setq AboutPaintableFactory.jcell_instance value))
(gv-define-simple-setter AboutPaintableFactory.jstatic_instance AboutPaintableFactory.jset_instance)

    
(defun AboutPaintableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AboutPaintableFactory.jstatic_instance)))))

    
(defun AboutPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'AboutPaintableFactory)))
    (AboutPaintableFactory.jinit_0 this)
    this))

(defun AboutPaintableFactory.jinit_0 (this)
    (setf (slot-value this 'f_paintableArray) (vector (NullPaintable.jm_getInstance_0)))
  (let (l_INFO l_DEVELOPERS)
    (cl-block jreturn
        (setf l_INFO (vector "Built with the" "AllBinary Platform" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) "Comments or Questions:" "support@allbinary.com"))
        (setf l_DEVELOPERS (vector "Developed By:" "Travis Berthelot"))
        (setf (JR.lexicalField this 'f_paintableArray) (jm_getPaintableArrayInstance_0 (AboutPaintable.jm_getInstance_2 l_INFO l_DEVELOPERS)))))
  this)


(JR.classPackage "AboutPaintableFactory" "org.allbinary.graphics.displayable.screen")

