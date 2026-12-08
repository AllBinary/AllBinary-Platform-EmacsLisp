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
;;;; package org.allbinary.game.layer.identification

(defclass GroupItemArrayFactoryInterface (JObject)
  ())

(defun GroupItemArrayFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'GroupItemArrayFactoryInterface)))
    (GroupItemArrayFactoryInterface.jinit_0 this)
    this))

(defun GroupItemArrayFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this GroupItemArrayFactoryInterface) l_groupInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "GroupItemArrayFactoryInterface" "org.allbinary.game.layer.identification")

