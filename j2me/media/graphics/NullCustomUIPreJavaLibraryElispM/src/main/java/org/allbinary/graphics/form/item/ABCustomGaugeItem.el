;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABCustomGaugeItem (ABCustomItem)
  ())

(defvar ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM :jnone)
(defun ABCustomGaugeItem.jstatic_NULL_GAUGE_ITEM ()
  (when (eq ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM :jnone) (setq ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM nil) (setq ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM (ABCustomGaugeItem.jnew_5 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) 1 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))))
  ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM)
(defun ABCustomGaugeItem.jset_NULL_GAUGE_ITEM (value) (setq ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM value))
(gv-define-simple-setter ABCustomGaugeItem.jstatic_NULL_GAUGE_ITEM ABCustomGaugeItem.jset_NULL_GAUGE_ITEM)

    
(defun ABCustomGaugeItem.jnew_5 (l_label l_maxValue l_initialValue l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABCustomGaugeItem)))
    (ABCustomGaugeItem.jinit_5 this l_label l_maxValue l_initialValue l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABCustomGaugeItem.jinit_5 (this l_label l_maxValue l_initialValue l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this l_label l_backgroundBasicColor l_foregroundBasicColor) nil)))
  this)
(JR.inheritStatics "ABCustomGaugeItem" "ABCustomItem")


(JR.classPackage "ABCustomGaugeItem" "org.allbinary.graphics.form.item")

