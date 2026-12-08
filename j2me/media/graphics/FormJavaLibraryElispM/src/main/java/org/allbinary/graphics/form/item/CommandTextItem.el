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
;;;; package org.allbinary.graphics.form.item

(defclass CommandTextItem (ABTextItem)
  ((f_command :initform nil)))

    
(defun CommandTextItem.jnew_5 (l_command l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'CommandTextItem)))
    (CommandTextItem.jinit_5 this l_command l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun CommandTextItem.jinit_5 (this l_command l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABTextItem" 5 this (jm_getLabel_0 l_command) l_layout l_altText l_backgroundBasicColor l_foregroundBasicColor)
     nil)
        (setf (JR.lexicalField this 'f_command) l_command)))
  this)

    
(unless (fboundp 'jm_isFocusable_0) (cl-defgeneric jm_isFocusable_0 (this)))
(cl-defmethod jm_isFocusable_0 ((this CommandTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getCommand_0) (cl-defgeneric jm_getCommand_0 (this)))
(cl-defmethod jm_getCommand_0 ((this CommandTextItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_command)))))
(JR.inheritStatics "CommandTextItem" "ABTextItem")


(JR.classPackage "CommandTextItem" "org.allbinary.graphics.form.item")

