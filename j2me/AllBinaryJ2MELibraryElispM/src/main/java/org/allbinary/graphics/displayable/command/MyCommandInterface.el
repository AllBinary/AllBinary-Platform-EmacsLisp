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
;;;; package org.allbinary.graphics.displayable.command

(defclass MyCommandInterface (JObject)
  ())

(defun MyCommandInterface.jnew_0 ()
  (let ((this (make-instance 'MyCommandInterface)))
    (MyCommandInterface.jinit_0 this)
    this))

(defun MyCommandInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this MyCommandInterface) l_command)
  (JR.throw (JR.newException "AbstractMethodError" "addCommand")))

    
(unless (fboundp 'jm_removeAllCommands_0) (cl-defgeneric jm_removeAllCommands_0 (this)))
(cl-defmethod jm_removeAllCommands_0 ((this MyCommandInterface))
  (JR.throw (JR.newException "AbstractMethodError" "removeAllCommands")))


(JR.classPackage "MyCommandInterface" "org.allbinary.graphics.displayable.command")

