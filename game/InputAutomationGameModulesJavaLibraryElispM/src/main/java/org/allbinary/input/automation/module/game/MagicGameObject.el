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
;;;; package org.allbinary.input.automation.module.game

(defclass MagicGameObject (MeteredGameObject)
  ((f_MP_LABEL :initform nil)))

(JR.registerInterfaces (quote MagicGameObject) (quote (MagicGameObjectInterface )))

    
(defun MagicGameObject.jnew_4 (l_bufferedImage l_minX l_maxX l_y)
  (let ((this (make-instance 'MagicGameObject)))
    (MagicGameObject.jinit_4 this l_bufferedImage l_minX l_maxX l_y)
    this))

(defun MagicGameObject.jinit_4 (this l_bufferedImage l_minX l_maxX l_y)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MeteredGameObject" 4 this l_bufferedImage l_minX l_maxX l_y)
    (setf (slot-value this 'f_MP_LABEL) "MP:") nil)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MagicGameObject))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_MP_LABEL))
        (jm_append_1 l_stringBuffer (JR.superCall (quote MeteredGameObject) (function jm_toString_0) this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "MagicGameObject" "MeteredGameObject")
(JR.inheritStatics "MagicGameObject" "MagicGameObjectInterface")


(JR.classPackage "MagicGameObject" "org.allbinary.input.automation.module.game")

