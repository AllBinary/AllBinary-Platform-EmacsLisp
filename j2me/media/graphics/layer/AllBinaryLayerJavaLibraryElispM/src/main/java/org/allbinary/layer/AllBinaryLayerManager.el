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

(defclass AllBinaryLayerManager (LayerManager)
  ((f_layerManagerEventHandler :initform nil)
   (f_createLayerManagerEvent :initform nil)
   (f_deleteLayerManagerEvent :initform nil)
   (f_basicLayerProcessorArray :initform nil)))

    
(defun AllBinaryLayerManager.jnew_0 ()
  (let ((this (make-instance 'AllBinaryLayerManager)))
    (AllBinaryLayerManager.jinit_0 this)
    this))

(defun AllBinaryLayerManager.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerManager" 1 this (LayerManagerNoDebug.jm_getInstance_0))
    (setf (slot-value this 'f_layerManagerEventHandler) (LayerManagerEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_createLayerManagerEvent) (LayerManagerEvent.jnew_2 this (slot-value (JR.lexicalField this 'f_layerManagerEventHandler) 'f_CREATE)))
    (setf (slot-value this 'f_deleteLayerManagerEvent) (LayerManagerEvent.jnew_2 this (slot-value (JR.lexicalField this 'f_layerManagerEventHandler) 'f_DELETE)))
    (setf (slot-value this 'f_basicLayerProcessorArray) (JR.newArray nil 0)) nil)))
  this)

    
(unless (fboundp 'jm_getLayerProcessorArray_0) (cl-defgeneric jm_getLayerProcessorArray_0 (this)))
(cl-defmethod jm_getLayerProcessorArray_0 ((this AllBinaryLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicLayerProcessorArray)))))

    
(unless (fboundp 'jm_setLayerProcessorArray_1) (cl-defgeneric jm_setLayerProcessorArray_1 (this p1)))
(cl-defmethod jm_setLayerProcessorArray_1 ((this AllBinaryLayerManager) l_layerProcessorArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicLayerProcessorArray) l_layerProcessorArray))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this AllBinaryLayerManager))
  (let (l_size l_layerProcessorInterface l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_basicLayerProcessorArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerProcessorInterface (aref (JR.lexicalField this 'f_basicLayerProcessorArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this AllBinaryLayerManager) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 this l_layerInterface))
            (progn
            (jm_appendProcessors_1 this l_layerInterface)
            (JR.superCall (quote LayerManager) (function jm_append_1) this l_layerInterface)))))))

    
(unless (fboundp 'jm_appendAt_2) (cl-defgeneric jm_appendAt_2 (this p1 p2)))
(cl-defmethod jm_appendAt_2 ((this AllBinaryLayerManager) l_layerInterface l_index)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 this l_layerInterface))
            (progn
            (jm_appendProcessors_1 this l_layerInterface)
            (JR.superCall (quote LayerManager) (function jm_appendAt_2) this l_layerInterface l_index)))))))

    
(unless (fboundp 'jm_appendProcessors_1) (cl-defgeneric jm_appendProcessors_1 (this p1)))
(cl-defmethod jm_appendProcessors_1 ((this AllBinaryLayerManager) l_layerInterface)
  (let (l_layerProcessorInterface l_index)
    (cl-block jreturn
        (jm_setLayerInterface_1 (JR.lexicalField this 'f_createLayerManagerEvent) l_layerInterface)
        (jm_fireEvent_1 (JR.lexicalField this 'f_layerManagerEventHandler) (JR.lexicalField this 'f_createLayerManagerEvent))
        (setf l_layerProcessorInterface nil)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_basicLayerProcessorArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_layerProcessorInterface (aref (JR.lexicalField this 'f_basicLayerProcessorArray) l_index))
            (if (jm_isProcessorLayer_1 l_layerProcessorInterface l_layerInterface)
                (progn
                (jm_append_1 (jm_getLayerManager_0 l_layerProcessorInterface) l_layerInterface))))))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this AllBinaryLayerManager) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_layerProcessorInterface l_index)
    (cl-block jreturn
        (jm_setLayerInterface_1 (JR.lexicalField this 'f_deleteLayerManagerEvent) l_layerInterface)
        (jm_fireDeleteEvent_1 (JR.lexicalField this 'f_layerManagerEventHandler) (JR.lexicalField this 'f_deleteLayerManagerEvent))
        (setf l_layerProcessorInterface nil)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_basicLayerProcessorArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_layerProcessorInterface (aref (JR.lexicalField this 'f_basicLayerProcessorArray) l_index))
            (jm_remove_1 (jm_getLayerManager_0 l_layerProcessorInterface) l_layerInterface)))))
        (JR.superCall (quote LayerManager) (function jm_remove_1) this l_layerInterface)))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this AllBinaryLayerManager))
  (let (l_layerProcessorInterface l_size l_index)
    (cl-block jreturn
        (setf l_layerProcessorInterface nil)
        (setf l_size (length (JR.lexicalField this 'f_basicLayerProcessorArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerProcessorInterface (aref (JR.lexicalField this 'f_basicLayerProcessorArray) l_index))
            (jm_process_1 l_layerProcessorInterface this))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_cleanup_0) (cl-defgeneric jm_cleanup_0 (this)))
(cl-defmethod jm_cleanup_0 ((this AllBinaryLayerManager))
  (let (l_layerProcessorInterface l_size l_index)
    (cl-block jreturn
        (setf l_layerProcessorInterface nil)
        (setf l_size (length (JR.lexicalField this 'f_basicLayerProcessorArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerProcessorInterface (aref (JR.lexicalField this 'f_basicLayerProcessorArray) l_index))
            (jm_cleanup_0 (jm_getLayerManager_0 l_layerProcessorInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.superCall (quote LayerManager) (function jm_cleanup_0) this))))
(JR.inheritStatics "AllBinaryLayerManager" "LayerManager")


(JR.classPackage "AllBinaryLayerManager" "org.allbinary.layer")

