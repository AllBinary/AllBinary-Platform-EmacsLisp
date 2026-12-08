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
;;;; package org.allbinary.layer

(defclass LayerInterfaceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_list :initform nil)
   (f_HASHTABLE_LABEL :initform nil)))

(defvar LayerInterfaceFactory.jcell_SINGLETON :jnone)
(defun LayerInterfaceFactory.jstatic_SINGLETON ()
  (when (eq LayerInterfaceFactory.jcell_SINGLETON :jnone) (setq LayerInterfaceFactory.jcell_SINGLETON nil) (setq LayerInterfaceFactory.jcell_SINGLETON (LayerInterfaceFactory.jnew_0)))
  LayerInterfaceFactory.jcell_SINGLETON)
(defun LayerInterfaceFactory.jset_SINGLETON (value) (setq LayerInterfaceFactory.jcell_SINGLETON value))
(gv-define-simple-setter LayerInterfaceFactory.jstatic_SINGLETON LayerInterfaceFactory.jset_SINGLETON)

(defun LayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'LayerInterfaceFactory)))
    (LayerInterfaceFactory.jinit_0 this)
    this))

(defun LayerInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_HASHTABLE_LABEL) "Hashtable: ")
  this)

    
(defun LayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerInterfaceFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this LayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_getNexInstance_4) (cl-defgeneric jm_getNexInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getNexInstance_4 ((this LayerInterfaceFactory) l_hashtable l_x l_y l_z)
  (let (l_commonStrings l_typeInteger l_layerInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_HASHTABLE_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf l_typeInteger (jm_get_1 l_hashtable (Layer.jstatic_ID)))
        (setf l_layerInterfaceFactoryInterface (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) (JR.i32 (- (jm_intValue_0 l_typeInteger) 1))))
        (cl-return-from jreturn (jm_getNextInstance_4 l_layerInterfaceFactoryInterface l_hashtable l_x l_y l_z)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this LayerInterfaceFactory) l_layerInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterfaceFactoryInterface))))


(JR.classPackage "LayerInterfaceFactory" "org.allbinary.layer")

