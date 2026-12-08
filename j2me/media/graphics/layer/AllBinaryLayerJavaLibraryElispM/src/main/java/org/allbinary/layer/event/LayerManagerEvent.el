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
;;;; package org.allbinary.layer.event

(defclass LayerManagerEvent (AllBinaryEventObject)
  ((f_layerInterface :initform nil)
   (f_crud :initform nil)))

    
(defun LayerManagerEvent.jnew_2 (l_layerManager l_crud)
  (let ((this (make-instance 'LayerManagerEvent)))
    (LayerManagerEvent.jinit_2 this l_layerManager l_crud)
    this))

(defun LayerManagerEvent.jinit_2 (this l_layerManager l_crud)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_layerManager)
    (setf (slot-value this 'f_layerInterface) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
     nil)
        (setf (JR.lexicalField this 'f_crud) l_crud)))
  this)

    
(unless (fboundp 'jm_getLayerInterface_0) (cl-defgeneric jm_getLayerInterface_0 (this)))
(cl-defmethod jm_getLayerInterface_0 ((this LayerManagerEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_layerInterface)))))

    
(unless (fboundp 'jm_setLayerInterface_1) (cl-defgeneric jm_setLayerInterface_1 (this p1)))
(cl-defmethod jm_setLayerInterface_1 ((this LayerManagerEvent) l_layerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LayerManagerEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "LayerManagerEvent: \\n"))
        (jm_append_1 l_stringBuffer "LayerInterface: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getLayerInterface_0 this)))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nCRUD: "))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_crud))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "LayerManagerEvent" "AllBinaryEventObject")


(JR.classPackage "LayerManagerEvent" "org.allbinary.layer.event")

