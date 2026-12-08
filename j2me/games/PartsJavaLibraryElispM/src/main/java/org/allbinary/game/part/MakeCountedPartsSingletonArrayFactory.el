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
;;;; package org.allbinary.game.part

(defclass MakeCountedPartsSingletonArrayFactory (JObject)
  ((f_logUtil :initform nil)
   (f_list :initform nil)))

(defvar MakeCountedPartsSingletonArrayFactory.jcell_instance :jnone)
(defun MakeCountedPartsSingletonArrayFactory.jstatic_instance ()
  (when (eq MakeCountedPartsSingletonArrayFactory.jcell_instance :jnone) (setq MakeCountedPartsSingletonArrayFactory.jcell_instance nil) (setq MakeCountedPartsSingletonArrayFactory.jcell_instance (MakeCountedPartsSingletonArrayFactory.jnew_0)))
  MakeCountedPartsSingletonArrayFactory.jcell_instance)
(defun MakeCountedPartsSingletonArrayFactory.jset_instance (value) (setq MakeCountedPartsSingletonArrayFactory.jcell_instance value))
(gv-define-simple-setter MakeCountedPartsSingletonArrayFactory.jstatic_instance MakeCountedPartsSingletonArrayFactory.jset_instance)

(defun MakeCountedPartsSingletonArrayFactory.jnew_0 ()
  (let ((this (make-instance 'MakeCountedPartsSingletonArrayFactory)))
    (MakeCountedPartsSingletonArrayFactory.jinit_0 this)
    this))

(defun MakeCountedPartsSingletonArrayFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
  this)

    
(defun MakeCountedPartsSingletonArrayFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MakeCountedPartsSingletonArrayFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getUpdated_1) (cl-defgeneric jm_getUpdated_1 (this p1)))
(cl-defmethod jm_getUpdated_1 ((this MakeCountedPartsSingletonArrayFactory) l_partInterfaceArray)
  (let (l_index l_countedBasicArrayList l_layerInterfaceFactoryInterface l_size l_stringBuffer l_commonStrings l_newPartInterfaceArray l_newSize)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) (BasicArrayListD.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_partInterfaceArray))
                (cl-block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_list) (aref l_partInterfaceArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_countedBasicArrayList (jm_getList_0 (CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0)))
        (setf l_layerInterfaceFactoryInterface nil)
        (setf l_size (jm_size_0 l_countedBasicArrayList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerInterfaceFactoryInterface (aref (slot-value l_countedBasicArrayList 'f_objectArray) l_index))
            (jm_add_1 (JR.lexicalField this 'f_list) (CountedLayerInterfaceFactoryPart.jnew_2 0 l_layerInterfaceFactoryInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Total Parts: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_list)))
        (jm_append_1 l_stringBuffer " Counted: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 l_countedBasicArrayList))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf l_newPartInterfaceArray (JR.newArray nil (jm_size_0 (JR.lexicalField this 'f_list))))
        (setf l_newSize (length l_newPartInterfaceArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_newSize)
                (cl-block jcontinue
            (setf (aref l_newPartInterfaceArray l_index) (jm_get_1 (JR.lexicalField this 'f_list) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_newPartInterfaceArray))))


(JR.classPackage "MakeCountedPartsSingletonArrayFactory" "org.allbinary.game.part")

