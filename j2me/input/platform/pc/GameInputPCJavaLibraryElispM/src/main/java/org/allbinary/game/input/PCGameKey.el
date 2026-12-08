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
;;;; package org.allbinary.game.input

(defclass PCGameKey (Input)
  ())

    
(defun PCGameKey.jnew_2 (l_keyCode l_name)
  (let ((this (make-instance 'PCGameKey)))
    (PCGameKey.jinit_2 this l_keyCode l_name)
    this))

(defun PCGameKey.jinit_2 (this l_keyCode l_name)
  (let (l_id)
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_keyCode l_name) nil)
        (setf l_id (jm_getId_0 this))
        (if (>= l_id 0)
            (progn
            (jm_add_2 (InputFactory.jm_getInstance_0) l_id this)))))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PCGameKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat "PCGameKey: " (JR.superCall (quote Input) (function jm_toString_0) this))))))

    
(defun PCGameKey.jm_getString_1 (l_keyCode)
  (let (l_input)
    (cl-block jreturn
        (setf l_input (jm_getInstanceById_1 (InputFactory.jm_getInstance_0) l_keyCode))
        (if (not (null l_input))
            (progn
            (cl-return-from jreturn (jm_getName_0 l_input)))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))
(JR.inheritStatics "PCGameKey" "Input")


(JR.classPackage "PCGameKey" "org.allbinary.game.input")

