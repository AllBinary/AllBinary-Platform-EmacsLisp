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
;;;; package org.allbinary.graphics.color

(defclass BasicColorSetUtil (JObject)
  ())

(defvar BasicColorSetUtil.jcell_instance :jnone)
(defun BasicColorSetUtil.jstatic_instance ()
  (when (eq BasicColorSetUtil.jcell_instance :jnone) (setq BasicColorSetUtil.jcell_instance nil) (setq BasicColorSetUtil.jcell_instance (BasicColorSetUtil.jnew_0)))
  BasicColorSetUtil.jcell_instance)
(defun BasicColorSetUtil.jset_instance (value) (setq BasicColorSetUtil.jcell_instance value))
(gv-define-simple-setter BasicColorSetUtil.jstatic_instance BasicColorSetUtil.jset_instance)

    
(defun BasicColorSetUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicColorSetUtil.jstatic_instance)))))

    
(defun BasicColorSetUtil.jnew_0 ()
  (let ((this (make-instance 'BasicColorSetUtil)))
    (BasicColorSetUtil.jinit_0 this)
    this))

(defun BasicColorSetUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setBasicColorP_2) (cl-defgeneric jm_setBasicColorP_2 (this p1 p2)))
(cl-defmethod jm_setBasicColorP_2 ((this BasicColorSetUtil) l_graphics l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (jm_intValue_0 l_basicColor)))))

    
(unless (fboundp 'jm_setBasicColorP3_3) (cl-defgeneric jm_setBasicColorP3_3 (this p1 p2 p3)))
(cl-defmethod jm_setBasicColorP3_3 ((this BasicColorSetUtil) l_graphics l_basicColor l_value)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics l_value))))


(JR.classPackage "BasicColorSetUtil" "org.allbinary.graphics.color")

