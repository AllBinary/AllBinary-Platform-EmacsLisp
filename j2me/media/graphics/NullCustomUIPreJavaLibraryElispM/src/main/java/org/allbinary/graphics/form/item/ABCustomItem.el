;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABCustomItem (JObject)
  ())

(defvar ABCustomItem.jcell_NULL_CUSTOM_ITEM :jnone)
(defun ABCustomItem.jstatic_NULL_CUSTOM_ITEM ()
  (when (eq ABCustomItem.jcell_NULL_CUSTOM_ITEM :jnone) (setq ABCustomItem.jcell_NULL_CUSTOM_ITEM nil) (setq ABCustomItem.jcell_NULL_CUSTOM_ITEM (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  ABCustomItem.jcell_NULL_CUSTOM_ITEM)
(defun ABCustomItem.jset_NULL_CUSTOM_ITEM (value) (setq ABCustomItem.jcell_NULL_CUSTOM_ITEM value))
(gv-define-simple-setter ABCustomItem.jstatic_NULL_CUSTOM_ITEM ABCustomItem.jset_NULL_CUSTOM_ITEM)

    
(defun ABCustomItem.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (ABCustomItem.jstatic_NULL_CUSTOM_ITEM) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (ABCustomItem.jstatic_NULL_CUSTOM_ITEM) (ABCustomItem.jnew_3 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
        (cl-return-from jreturn (ABCustomItem.jstatic_NULL_CUSTOM_ITEM)))))

    
(defun ABCustomItem.jnew_3 (l_label l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABCustomItem)))
    (ABCustomItem.jinit_3 this l_label l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABCustomItem.jinit_3 (this l_label l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setOwner_1) (cl-defgeneric jm_setOwner_1 (this p1)))
(cl-defmethod jm_setOwner_1 ((this ABCustomItem) l_owner)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ABCustomItem) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintUnselected_3) (cl-defgeneric jm_paintUnselected_3 (this p1 p2 p3)))
(cl-defmethod jm_paintUnselected_3 ((this ABCustomItem) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isFocusable_0) (cl-defgeneric jm_isFocusable_0 (this)))
(cl-defmethod jm_isFocusable_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getLabel_0) (cl-defgeneric jm_getLabel_0 (this)))
(cl-defmethod jm_getLabel_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_setLabel_1) (cl-defgeneric jm_setLabel_1 (this p1)))
(cl-defmethod jm_setLabel_1 ((this ABCustomItem) l_label)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this ABCustomItem) l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0.0))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this ABCustomItem) l_value)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getMinimumWidth_0) (cl-defgeneric jm_getMinimumWidth_0 (this)))
(cl-defmethod jm_getMinimumWidth_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getMinimumHeight_0) (cl-defgeneric jm_getMinimumHeight_0 (this)))
(cl-defmethod jm_getMinimumHeight_0 ((this ABCustomItem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_preMeasurement_1) (cl-defgeneric jm_preMeasurement_1 (this p1)))
(cl-defmethod jm_preMeasurement_1 ((this ABCustomItem) l_graphics)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ABCustomItem" "org.allbinary.graphics.form.item")

