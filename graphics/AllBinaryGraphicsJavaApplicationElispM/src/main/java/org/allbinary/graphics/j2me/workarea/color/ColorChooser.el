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
;;;; package org.allbinary.graphics.j2me.workarea.color

(defclass ColorChooser (JPanel)
  ((f_jColorChooser1 :initform nil)))

    
(defun ColorChooser.jnew_0 ()
  (let ((this (make-instance 'ColorChooser)))
    (ColorChooser.jinit_0 this)
    this))

(defun ColorChooser.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ColorChooser))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jColorChooser1) (JColorChooser.jnew_0))
        (jm_setLayout_1 this (BorderLayout.jnew_0))
        (jm_add_2 this (JR.lexicalField this 'f_jColorChooser1) (BorderLayout.jstatic_CENTER)))))
(JR.inheritStatics "ColorChooser" "JPanel")


(JR.classPackage "ColorChooser" "org.allbinary.graphics.j2me.workarea.color")

