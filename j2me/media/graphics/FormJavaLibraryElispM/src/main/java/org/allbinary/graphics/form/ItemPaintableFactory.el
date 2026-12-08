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
;;;; package org.allbinary.graphics.form

(defclass ItemPaintableFactory (ItemPaintable)
  ())

(defvar ItemPaintableFactory.jcell_instance :jnone)
(defun ItemPaintableFactory.jstatic_instance ()
  (when (eq ItemPaintableFactory.jcell_instance :jnone) (setq ItemPaintableFactory.jcell_instance nil) (setq ItemPaintableFactory.jcell_instance (ItemPaintableFactory.jnew_0)))
  ItemPaintableFactory.jcell_instance)
(defun ItemPaintableFactory.jset_instance (value) (setq ItemPaintableFactory.jcell_instance value))
(gv-define-simple-setter ItemPaintableFactory.jstatic_instance ItemPaintableFactory.jset_instance)

(defun ItemPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'ItemPaintableFactory)))
    (ItemPaintableFactory.jinit_0 this)
    this))

(defun ItemPaintableFactory.jinit_0 (this)
  (JR.superInit "ItemPaintable" 0 this)
  this)

    
(defun ItemPaintableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ItemPaintableFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceItemPaintable_1) (cl-defgeneric jm_getInstanceItemPaintable_1 (this p1)))
(cl-defmethod jm_getInstanceItemPaintable_1 ((this ItemPaintableFactory) l_paintableForm)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ItemPaintableFactory.jstatic_instance)))))
(JR.inheritStatics "ItemPaintableFactory" "ItemPaintable")


(JR.classPackage "ItemPaintableFactory" "org.allbinary.graphics.form")

