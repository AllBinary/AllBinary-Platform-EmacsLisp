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

(defclass LayerManagerLogging (LayerManagerLoggingBase)
  ((f_logUtil :initform nil)
   (f_stringBuilder :initform nil)
   (f_APPEND :initform nil)
   (f_APPEND_ :initform nil)
   (f__AT_ :initform nil)
   (f_ATTEMPT_REMOVE_ :initform nil)
   (f_REMOVE_ :initform nil)
   (f_REMOVE :initform nil)
   (f_DID_NOT_REMOVE :initform nil)
   (f_CLEAR :initform nil)))

(defvar LayerManagerLogging.jcell_instance :jnone)
(defun LayerManagerLogging.jstatic_instance ()
  (when (eq LayerManagerLogging.jcell_instance :jnone) (setq LayerManagerLogging.jcell_instance nil) (setq LayerManagerLogging.jcell_instance (LayerManagerLogging.jnew_0)))
  LayerManagerLogging.jcell_instance)
(defun LayerManagerLogging.jset_instance (value) (setq LayerManagerLogging.jcell_instance value))
(gv-define-simple-setter LayerManagerLogging.jstatic_instance LayerManagerLogging.jset_instance)

(defvar LayerManagerLogging.jcell_removeFailed :jnone)
(defun LayerManagerLogging.jstatic_removeFailed ()
  (when (eq LayerManagerLogging.jcell_removeFailed :jnone) (setq LayerManagerLogging.jcell_removeFailed nil) (setq LayerManagerLogging.jcell_removeFailed nil))
  LayerManagerLogging.jcell_removeFailed)
(defun LayerManagerLogging.jset_removeFailed (value) (setq LayerManagerLogging.jcell_removeFailed value))
(gv-define-simple-setter LayerManagerLogging.jstatic_removeFailed LayerManagerLogging.jset_removeFailed)

(defun LayerManagerLogging.jnew_0 ()
  (let ((this (make-instance 'LayerManagerLogging)))
    (LayerManagerLogging.jinit_0 this)
    this))

(defun LayerManagerLogging.jinit_0 (this)
  (JR.superInit "LayerManagerLoggingBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
    (setf (slot-value this 'f_APPEND) "append")
    (setf (slot-value this 'f_APPEND_) " append: ")
    (setf (slot-value this 'f__AT_) " at: ")
    (setf (slot-value this 'f_ATTEMPT_REMOVE_) " Remove Attempt: ")
    (setf (slot-value this 'f_REMOVE_) " Remove: ")
    (setf (slot-value this 'f_REMOVE) "remove")
    (setf (slot-value this 'f_DID_NOT_REMOVE) " Did not remove: ")
    (setf (slot-value this 'f_CLEAR) " Clear List")
  this)

    
(defun LayerManagerLogging.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerManagerLogging.jstatic_instance)))))

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this LayerManagerLogging) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_APPEND_)) (jm_getName_0 l_layerInterface))) this (JR.lexicalField this 'f_APPEND))))))

    
(unless (fboundp 'jm_appendAt_2) (cl-defgeneric jm_appendAt_2 (this p1 p2)))
(cl-defmethod jm_appendAt_2 ((this LayerManagerLogging) l_layerInterface l_index)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_APPEND_)) (jm_getName_0 l_layerInterface)) (JR.lexicalField this 'f__AT_)) l_index)) this (JR.lexicalField this 'f_APPEND))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this LayerManagerLogging) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (null l_layerInterface)
            (progn
            (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_ATTEMPT_REMOVE_)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_layerInterface))) this (JR.lexicalField this 'f_REMOVE)))
            (progn
            (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_ATTEMPT_REMOVE_)) (jm_getName_0 l_layerInterface))) this (JR.lexicalField this 'f_REMOVE))))))))

    
(unless (fboundp 'jm_removeResult_3) (cl-defgeneric jm_removeResult_3 (this p1 p2 p3)))
(cl-defmethod jm_removeResult_3 ((this LayerManagerLogging) l_layerManager l_layerInterface l_result)
  (if (or (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'LayerManager) (not (JR.instanceOf l_layerManager 'LayerManager))) (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layerInterface 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (null l_layerInterface)
            (progn
            (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_REMOVE_)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_layerInterface))) this (JR.lexicalField this 'f_REMOVE)))
            (if l_result
            (progn
            (if (LayerManagerLogging.jstatic_removeFailed)
                (progn
                (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_REMOVE_)) (jm_getName_0 l_layerInterface))) this (JR.lexicalField this 'f_REMOVE)))))
            (progn
            (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_DID_NOT_REMOVE)) (jm_getName_0 l_layerInterface))) this (JR.lexicalField this 'f_REMOVE))
            (setf (LayerManagerLogging.jstatic_removeFailed) t))))))))

    
(unless (fboundp 'jm_log_1) (cl-defgeneric jm_log_1 (this p1)))
(cl-defmethod jm_log_1 ((this LayerManagerLogging) l_layerManager)
  (let (l_size l_commonSeps l_allBinaryLayer l_index)
    (cl-block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
        (setf l_size (jm_getSize_0 l_layerManager))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 (jm_append_1 (JR.lexicalField this 'f_stringBuilder) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) l_layerManager))) (slot-value l_commonSeps 'f_COLON_SEP))
        (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) l_size) (slot-value l_commonSeps 'f_COLON_SEP))
        (setf l_allBinaryLayer nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_allBinaryLayer (jm_getLayerAt_1 l_layerManager l_index))
            (jm_append_1 (jm_append_1 (JR.lexicalField this 'f_stringBuilder) (jm_getName_0 l_allBinaryLayer)) (slot-value l_commonSeps 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (JR.lexicalField this 'f_stringBuilder)) this (JR.lexicalField this 'f_REMOVE)))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this LayerManagerLogging))
  (let ()
    (cl-block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (JR.lexicalField this 'f_stringBuilder) (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)) (JR.lexicalField this 'f_CLEAR))) this (JR.lexicalField this 'f_CLEAR)))))
(JR.inheritStatics "LayerManagerLogging" "LayerManagerLoggingBase")


(JR.classPackage "LayerManagerLogging" "org.allbinary.layer")

