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
;;;; package org.allbinary.game.configuration

(defclass GameConfiguration (JObject)
  ((f_name :initform nil)
   (f_defaultValue :initform nil)
   (f_value :initform nil)
   (f_minValue :initform nil)
   (f_maxValue :initform nil)
   (f_modifiable :initform nil)))

(defvar GameConfiguration.jcell_MIN_VALUE :jnone)
(defun GameConfiguration.jstatic_MIN_VALUE ()
  (when (eq GameConfiguration.jcell_MIN_VALUE :jnone) (setq GameConfiguration.jcell_MIN_VALUE nil) (setq GameConfiguration.jcell_MIN_VALUE (Integer.jstatic_MIN_VALUE)))
  GameConfiguration.jcell_MIN_VALUE)
(defun GameConfiguration.jset_MIN_VALUE (value) (setq GameConfiguration.jcell_MIN_VALUE value))
(gv-define-simple-setter GameConfiguration.jstatic_MIN_VALUE GameConfiguration.jset_MIN_VALUE)

    
(defun GameConfiguration.jnew_4 (l_name l_defaultValue l_minValue l_maxValue)
  (let ((this (make-instance 'GameConfiguration)))
    (GameConfiguration.jinit_4 this l_name l_defaultValue l_minValue l_maxValue)
    this))

(defun GameConfiguration.jinit_4 (this l_name l_defaultValue l_minValue l_maxValue)
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_defaultValue) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_value) (GameConfiguration.jstatic_MIN_VALUE))
    (setf (slot-value this 'f_minValue) (JR.lexicalField this 'f_defaultValue))
    (setf (slot-value this 'f_maxValue) (JR.lexicalField this 'f_defaultValue))
    (setf (slot-value this 'f_modifiable) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE))
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_setDefaultValue_1 this l_defaultValue)
        (setf (JR.lexicalField this 'f_value) (jm_getDefaultValue_0 this))
        (jm_setMinValue_1 this l_minValue)
        (jm_setMaxValue_1 this l_maxValue)
        (jm_put_2 (jm_getHashtable_0 (GameConfigurationSingleton.jm_getInstance_0)) (jm_getName_0 this) this)))
  this)

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this GameConfiguration) l_value)
  (let (l_oldValue)
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_value) l_value))
            (progn
            (setf l_oldValue (JR.lexicalField this 'f_value))
            (setf (JR.lexicalField this 'f_value) l_value)
            (jm_fireEvent_1 (GameFeatureEventHandler.jm_getInstance_0) (GameFeatureEvent.jnew_2 this (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_name)) " value: from: ") (jm_intValue_0 l_oldValue)) " to ") (jm_intValue_0 (JR.lexicalField this 'f_value)))))))))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_setMaxValue_1) (cl-defgeneric jm_setMaxValue_1 (this p1)))
(cl-defmethod jm_setMaxValue_1 ((this GameConfiguration) l_maxValue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxValue) l_maxValue))))

    
(unless (fboundp 'jm_getMaxValue_0) (cl-defgeneric jm_getMaxValue_0 (this)))
(cl-defmethod jm_getMaxValue_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxValue)))))

    
(unless (fboundp 'jm_setMinValue_1) (cl-defgeneric jm_setMinValue_1 (this p1)))
(cl-defmethod jm_setMinValue_1 ((this GameConfiguration) l_minValue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minValue) l_minValue))))

    
(unless (fboundp 'jm_getMinValue_0) (cl-defgeneric jm_getMinValue_0 (this)))
(cl-defmethod jm_getMinValue_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minValue)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GameConfiguration) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setDefaultValue_1) (cl-defgeneric jm_setDefaultValue_1 (this p1)))
(cl-defmethod jm_setDefaultValue_1 ((this GameConfiguration) l_defaultValue)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_defaultValue) l_defaultValue))))

    
(unless (fboundp 'jm_getDefaultValue_0) (cl-defgeneric jm_getDefaultValue_0 (this)))
(cl-defmethod jm_getDefaultValue_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_defaultValue)))))

    
(unless (fboundp 'jm_setDefault_0) (cl-defgeneric jm_setDefault_0 (this)))
(cl-defmethod jm_setDefault_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (jm_setValue_1 this (jm_getDefaultValue_0 this)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameConfiguration))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Name: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_name))
        (jm_append_1 l_stringBuffer " Min: ")
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getMinValue_0 this)))
        (jm_append_1 l_stringBuffer " Max: ")
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getMaxValue_0 this)))
        (jm_append_1 l_stringBuffer " Value: ")
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getValue_0 this)))
        (jm_append_1 l_stringBuffer " Default: ")
        (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getDefaultValue_0 this)))
        (jm_append_1 l_stringBuffer " Modifiable: ")
        (jm_appendboolean_1 l_stringBuffer (jm_booleanValue_0 (jm_isModifiable_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_setModifiable_1) (cl-defgeneric jm_setModifiable_1 (this p1)))
(cl-defmethod jm_setModifiable_1 ((this GameConfiguration) l_modifiable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_modifiable) l_modifiable))))

    
(unless (fboundp 'jm_isModifiable_0) (cl-defgeneric jm_isModifiable_0 (this)))
(cl-defmethod jm_isModifiable_0 ((this GameConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_modifiable)))))


(JR.classPackage "GameConfiguration" "org.allbinary.game.configuration")

