;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.analog

(defclass AnalogLocationInputFactory (JObject)
  ((f_list :initform nil)))

(defvar AnalogLocationInputFactory.jcell_instance :jnone)
(defun AnalogLocationInputFactory.jstatic_instance ()
  (when (eq AnalogLocationInputFactory.jcell_instance :jnone) (setq AnalogLocationInputFactory.jcell_instance nil) (setq AnalogLocationInputFactory.jcell_instance (AnalogLocationInputFactory.jnew_0)))
  AnalogLocationInputFactory.jcell_instance)
(defun AnalogLocationInputFactory.jset_instance (value) (setq AnalogLocationInputFactory.jcell_instance value))
(gv-define-simple-setter AnalogLocationInputFactory.jstatic_instance AnalogLocationInputFactory.jset_instance)

    
(defun AnalogLocationInputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnalogLocationInputFactory.jstatic_instance)))))

    
(defun AnalogLocationInputFactory.jnew_0 ()
  (let ((this (make-instance 'AnalogLocationInputFactory)))
    (AnalogLocationInputFactory.jinit_0 this)
    this))

(defun AnalogLocationInputFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addPlayer_1) (cl-defgeneric jm_addPlayer_1 (this p1)))
(cl-defmethod jm_addPlayer_1 ((this AnalogLocationInputFactory) l_playerInputId)
  (let (l_analogLocationInput)
    (cl-block jreturn
        (setf l_analogLocationInput (AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT))
        (if (< l_playerInputId (jm_size_0 (JR.lexicalField this 'f_list)))
            (progn
            (setf l_analogLocationInput (jm_get_1 (JR.lexicalField this 'f_list) l_playerInputId))))
        (if (eq l_analogLocationInput (AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT))
            (progn
            (setf l_analogLocationInput (AnalogLocationInput.jnew_1 l_playerInputId))
            (jm_add_1 (JR.lexicalField this 'f_list) l_analogLocationInput))))))

    
(unless (fboundp 'jm_getInstanceForPlayer_1) (cl-defgeneric jm_getInstanceForPlayer_1 (this p1)))
(cl-defmethod jm_getInstanceForPlayer_1 ((this AnalogLocationInputFactory) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_list) l_playerInputId)))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this AnalogLocationInputFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))


(JR.classPackage "AnalogLocationInputFactory" "org.allbinary.game.input.analog")

