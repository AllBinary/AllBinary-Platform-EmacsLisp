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
;;;; package org.allbinary.game.layer.pickup

(defclass CountedPickedUpLayerInterfaceFactoryPool (JObject)
  ((f_list :initform nil)))

(defvar CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON :jnone)
(defun CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON ()
  (when (eq CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON :jnone) (setq CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON nil) (setq CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON (CountedPickedUpLayerInterfaceFactoryPool.jnew_0)))
  CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON)
(defun CountedPickedUpLayerInterfaceFactoryPool.jset_SINGLETON (value) (setq CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON value))
(gv-define-simple-setter CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON CountedPickedUpLayerInterfaceFactoryPool.jset_SINGLETON)

    
(defun CountedPickedUpLayerInterfaceFactoryPool.jnew_0 ()
  (let ((this (make-instance 'CountedPickedUpLayerInterfaceFactoryPool)))
    (CountedPickedUpLayerInterfaceFactoryPool.jinit_0 this)
    this))

(defun CountedPickedUpLayerInterfaceFactoryPool.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this CountedPickedUpLayerInterfaceFactoryPool))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))

    
(defun CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON)))))

    
(defun CountedPickedUpLayerInterfaceFactoryPool.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON) (CountedPickedUpLayerInterfaceFactoryPool.jnew_0)))))


(JR.classPackage "CountedPickedUpLayerInterfaceFactoryPool" "org.allbinary.game.layer.pickup")

