;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.layer

(defclass LayerManager (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_systemWrapper :initform nil)
   (f_tsUtil :initform nil)
   (f_layerManagerLogging :initform nil)
   (f_list :initform nil)
   (f_anyType :initform nil)))

    
(defun LayerManager.jnew_1 (l_layerManagerLogging)
  (let ((this (make-instance 'LayerManager)))
    (LayerManager.jinit_1 this l_layerManagerLogging)
    this))

(defun LayerManager.jinit_1 (this l_layerManagerLogging)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_systemWrapper) (ABSystemWrapper.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_anyType) (SynchObject.jnew_0))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_layerManagerLogging) l_layerManagerLogging)))
  this)

    
(unless (fboundp 'jm_contains_1) (cl-defgeneric jm_contains_1 (this p1)))
(cl-defmethod jm_contains_1 ((this LayerManager) l_layerInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_list) l_layerInterface)))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this LayerManager) l_layerInterface)
  (let (l_had l_nextLayerInterface l_size l_index)
    (cl-block jreturn
        (setf l_had (jm_remove_1 (JR.lexicalField this 'f_list) l_layerInterface))
        (if l_had
            (progn
            (setf l_nextLayerInterface nil)
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextLayerInterface (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (if (> (jm_getZP_0 l_layerInterface) (jm_getZP_0 l_nextLayerInterface))
                    (progn
                    (jm_addAt_2 (JR.lexicalField this 'f_list) l_index l_layerInterface)
                    (cl-return-from jreturn))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterface))))))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this LayerManager) l_layerInterface)
  (let (l_nextLayerInterface l_size l_index)
    (cl-block jreturn
        (setf l_nextLayerInterface nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextLayerInterface (jm_get_1 (JR.lexicalField this 'f_list) l_index))
            (if (> (jm_getZP_0 l_layerInterface) (jm_getZP_0 l_nextLayerInterface))
                (progn
                (jm_appendAt_2 this l_layerInterface l_index)
                (cl-return-from jreturn))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_append_1 this l_layerInterface))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this LayerManager) l_layerInterface)
  (let ()
    (cl-block jreturn
        (jm_append_1 (JR.lexicalField this 'f_layerManagerLogging) l_layerInterface)
        (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterface))))

    
(unless (fboundp 'jm_appendAt_2) (cl-defgeneric jm_appendAt_2 (this p1 p2)))
(cl-defmethod jm_appendAt_2 ((this LayerManager) l_layerInterface l_index)
  (let ()
    (cl-block jreturn
        (jm_appendAt_2 (JR.lexicalField this 'f_layerManagerLogging) l_layerInterface l_index)
        (jm_addAt_2 (JR.lexicalField this 'f_list) l_index l_layerInterface))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this LayerManager) l_layerInterface)
  (let (l_result)
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_anyType))
            (jm_remove_1 (JR.lexicalField this 'f_layerManagerLogging) l_layerInterface)
            (setf l_result (jm_remove_1 (JR.lexicalField this 'f_list) l_layerInterface))
            (jm_removeResult_3 (JR.lexicalField this 'f_layerManagerLogging) this l_layerInterface l_result)))))

    
(unless (fboundp 'jm_getLayerAt_1) (cl-defgeneric jm_getLayerAt_1 (this p1)))
(cl-defmethod jm_getLayerAt_1 ((this LayerManager) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this LayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_cleanup_0) (cl-defgeneric jm_cleanup_0 (this)))
(cl-defmethod jm_cleanup_0 ((this LayerManager))
  (let ()
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_anyType))
            (jm_clear_0 (JR.lexicalField this 'f_list))
            (jm_clear_0 (JR.lexicalField this 'f_layerManagerLogging))
            (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
            (jm_gc_0 (JR.lexicalField this 'f_tsUtil))))))

    
(unless (fboundp 'jm_paint_3) (cl-defgeneric jm_paint_3 (this p1 p2 p3)))
(cl-defmethod jm_paint_3 ((this LayerManager) l_g l_x l_y)
  (let (l_comp l_index)
    (cl-block jreturn
        (JR.withMonitor ((JR.lexicalField this 'f_anyType))
            (setf l_comp nil)
            (progn
                (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
                (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                    (cl-block jcontinue
                (setf l_comp (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (if (and (not (null l_comp)) (jm_isVisible_0 l_comp))
                    (progn
                    (jm_paint_1 l_comp l_g)))))))))))


(JR.classPackage "LayerManager" "org.allbinary.layer")

