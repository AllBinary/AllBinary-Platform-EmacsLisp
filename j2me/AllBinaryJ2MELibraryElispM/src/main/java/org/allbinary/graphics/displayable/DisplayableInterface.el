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
;;;; package org.allbinary.graphics.displayable

(defclass DisplayableInterface (JObject)
  ())

(defun DisplayableInterface.jnew_0 ()
  (let ((this (make-instance 'DisplayableInterface)))
    (DisplayableInterface.jinit_0 this)
    this))

(defun DisplayableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this DisplayableInterface) l_cmd)
  (JR.throw (JR.newException "AbstractMethodError" "addCommand")))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this DisplayableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHeight")))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this DisplayableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWidth")))

    
(unless (fboundp 'jm_removeCommand_1) (cl-defgeneric jm_removeCommand_1 (this p1)))
(cl-defmethod jm_removeCommand_1 ((this DisplayableInterface) l_cmd)
  (JR.throw (JR.newException "AbstractMethodError" "removeCommand")))

    
(unless (fboundp 'jm_setCommandListener_1) (cl-defgeneric jm_setCommandListener_1 (this p1)))
(cl-defmethod jm_setCommandListener_1 ((this DisplayableInterface) l_l)
  (JR.throw (JR.newException "AbstractMethodError" "setCommandListener")))


(JR.classPackage "DisplayableInterface" "org.allbinary.graphics.displayable")

