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

(defclass LayerProcessor (JObject)
  ((f_commonStrings :initform nil)
   (f_layerManager :initform nil)))

(JR.registerInterfaces (quote LayerProcessor) (quote (LayerProcessorInterface )))

    
(defun LayerProcessor.jnew_1 (l_layerManager)
  (let ((this (make-instance 'LayerProcessor)))
    (LayerProcessor.jinit_1 this l_layerManager)
    this))

(defun LayerProcessor.jinit_1 (this l_layerManager)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerManager) l_layerManager)))
  this)

    
(unless (fboundp 'jm_processAt_3) (cl-defgeneric jm_processAt_3 (this p1 p2 p3)))
(cl-defmethod jm_processAt_3 ((this LayerProcessor) l_allBinaryLayerManager l_layerInterface l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_isProcessorLayer_1) (cl-defgeneric jm_isProcessorLayer_1 (this p1)))
(cl-defmethod jm_isProcessorLayer_1 ((this LayerProcessor) l_layerInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_getLayerManager_0) (cl-defgeneric jm_getLayerManager_0 (this)))
(cl-defmethod jm_getLayerManager_0 ((this LayerProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_layerManager)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this LayerProcessor) l_allBinaryLayerManager)
  (let (l_layerManager l_size l_index)
    (cl-block jreturn
        (setf l_layerManager (jm_getLayerManager_0 this))
        (setf l_size (jm_getSize_0 l_layerManager))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_processAt_3 this l_allBinaryLayerManager (jm_getLayerAt_1 l_layerManager l_index) l_index))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "LayerProcessor" "LayerProcessorInterface")


(JR.classPackage "LayerProcessor" "org.allbinary.layer")

