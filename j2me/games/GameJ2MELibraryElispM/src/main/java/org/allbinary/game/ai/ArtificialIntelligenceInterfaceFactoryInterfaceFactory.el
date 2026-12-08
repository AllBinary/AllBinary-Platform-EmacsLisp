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
;;;; package org.allbinary.game.ai

(defclass ArtificialIntelligenceInterfaceFactoryInterfaceFactory (JObject)
  ((f_list :initform nil)))

(defvar ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON :jnone)
(defun ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON ()
  (when (eq ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON :jnone) (setq ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON nil) (setq ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jnew_0)))
  ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON)
(defun ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jset_SINGLETON (value) (setq ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON value))
(gv-define-simple-setter ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jset_SINGLETON)

(defun ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory)))
    (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this ArtificialIntelligenceInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0)))))

    
(defun ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_getInstanceFromCollection_1) (cl-defgeneric jm_getInstanceFromCollection_1 (this p1)))
(cl-defmethod jm_getInstanceFromCollection_1 ((this ArtificialIntelligenceInterfaceFactoryInterfaceFactory) l_hashtable)
  (let (l_typeInteger l_type l_artificialIntelligenceInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_typeInteger (jm_get_1 l_hashtable (BasicAI.jstatic_ID)))
        (setf l_type (jm_intValue_0 l_typeInteger))
        (setf l_artificialIntelligenceInterfaceFactoryInterface (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) (JR.i32 (- l_type 1))))
        (cl-return-from jreturn l_artificialIntelligenceInterfaceFactoryInterface))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ArtificialIntelligenceInterfaceFactoryInterfaceFactory) l_artificialIntelligenceInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_artificialIntelligenceInterfaceFactoryInterface))))


(JR.classPackage "ArtificialIntelligenceInterfaceFactoryInterfaceFactory" "org.allbinary.game.ai")

