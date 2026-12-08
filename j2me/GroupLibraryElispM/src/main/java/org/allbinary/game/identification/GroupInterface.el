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
;;;; package org.allbinary.game.identification

(defclass GroupInterface (JObject)
  ())

(defun GroupInterface.jnew_0 ()
  (let ((this (make-instance 'GroupInterface)))
    (GroupInterface.jinit_0 this)
    this))

(defun GroupInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getGroupName_0) (cl-defgeneric jm_getGroupName_0 (this)))
(cl-defmethod jm_getGroupName_0 ((this GroupInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGroupName")))

    
(unless (fboundp 'jm_getGroupId_0) (cl-defgeneric jm_getGroupId_0 (this)))
(cl-defmethod jm_getGroupId_0 ((this GroupInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGroupId")))


(JR.classPackage "GroupInterface" "org.allbinary.game.identification")

