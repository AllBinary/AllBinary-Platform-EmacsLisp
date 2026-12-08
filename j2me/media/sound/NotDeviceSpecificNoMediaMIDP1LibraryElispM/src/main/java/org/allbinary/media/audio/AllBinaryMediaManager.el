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
;;;; package org.allbinary.media.audio

;NotDeviceSpecificNoMediaMIDP1Library
(defclass AllBinaryMediaManager (JObject)
  ())

(defvar AllBinaryMediaManager.jcell_THIS :jnone)
(defun AllBinaryMediaManager.jstatic_THIS ()
  (when (eq AllBinaryMediaManager.jcell_THIS :jnone) (setq AllBinaryMediaManager.jcell_THIS nil) (setq AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerNoMediaMIDP1"))
  AllBinaryMediaManager.jcell_THIS)
(defun AllBinaryMediaManager.jset_THIS (value) (setq AllBinaryMediaManager.jcell_THIS value))
(gv-define-simple-setter AllBinaryMediaManager.jstatic_THIS AllBinaryMediaManager.jset_THIS)

    
(defun AllBinaryMediaManager.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMediaManager)))
    (AllBinaryMediaManager.jinit_0 this)
    this))

(defun AllBinaryMediaManager.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllBinaryMediaManager.jm_isMuted_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(defun AllBinaryMediaManager.jm_setMuted_1 (l_aMuted)
  (let ()
    (cl-block jreturn nil)))

    
(defun AllBinaryMediaManager.jm_update_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(defun AllBinaryMediaManager.jm_init_1 (l_soundsFactoryInterface)
  (let (l_logUtil l_commonString)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) (slot-value l_commonString 'f_INIT))
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Media Manager")
        (jm_init_0 (Sounds.jnew_1 l_soundsFactoryInterface)))))

    
(defun AllBinaryMediaManager.jm_shutdown_1 (l_soundsFactoryInterface)
  (let ()
    (cl-block jreturn
        (jm_stopAll_0 (Sounds.jnew_1 l_soundsFactoryInterface))
        (jm_closeAll_0 (Sounds.jnew_1 l_soundsFactoryInterface))
        (jm_gc_0 (TsUtil.jm_getInstance_0)))))

    
(defun AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (l_stream l_type)
  (let (l_logUtil l_commonString)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) "creatPlayer(InputStream)")
        (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER)))))

    
(defun AllBinaryMediaManager.jm_createPlayer_1 (l_locator)
  (let (l_logUtil l_commonString)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) "creatPlayer(locator)")
        (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER)))))

    
(defun AllBinaryMediaManager.jm_playTone_3 (l_frequency l_time l_volume)
  (let ()
    (cl-block jreturn nil)))

    
(defun AllBinaryMediaManager.jm_getSupportedContentTypes_1 (l_protocol)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0))))))

    
(defun AllBinaryMediaManager.jm_getSupportedProtocols_1 (l_content_type)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0))))))


(JR.classPackage "AllBinaryMediaManager" "org.allbinary.media.audio")

