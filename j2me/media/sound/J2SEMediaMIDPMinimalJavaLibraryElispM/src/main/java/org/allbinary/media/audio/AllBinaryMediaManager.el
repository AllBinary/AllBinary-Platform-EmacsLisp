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

;J2SEMediaMIDPMinimalJavaLibrary
(defclass AllBinaryMediaManager (JObject)
  ())

(defvar AllBinaryMediaManager.jcell_THIS :jnone)
(defun AllBinaryMediaManager.jstatic_THIS ()
  (when (eq AllBinaryMediaManager.jcell_THIS :jnone) (setq AllBinaryMediaManager.jcell_THIS nil) (setq AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerPC"))
  AllBinaryMediaManager.jcell_THIS)
(defun AllBinaryMediaManager.jset_THIS (value) (setq AllBinaryMediaManager.jcell_THIS value))
(gv-define-simple-setter AllBinaryMediaManager.jstatic_THIS AllBinaryMediaManager.jset_THIS)

(defvar AllBinaryMediaManager.jcell_CREATE_PLAYER :jnone)
(defun AllBinaryMediaManager.jstatic_CREATE_PLAYER ()
  (when (eq AllBinaryMediaManager.jcell_CREATE_PLAYER :jnone) (setq AllBinaryMediaManager.jcell_CREATE_PLAYER nil) (setq AllBinaryMediaManager.jcell_CREATE_PLAYER "createPlayer"))
  AllBinaryMediaManager.jcell_CREATE_PLAYER)
(defun AllBinaryMediaManager.jset_CREATE_PLAYER (value) (setq AllBinaryMediaManager.jcell_CREATE_PLAYER value))
(gv-define-simple-setter AllBinaryMediaManager.jstatic_CREATE_PLAYER AllBinaryMediaManager.jset_CREATE_PLAYER)

    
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

    
(defun AllBinaryMediaManager.jm_createPlayer_1 (l_resource)
  (let (l_inputStream l_bufferedInputStream l_logUtil l_commonString)
    (cl-block jreturn
        (if (and (and (not (null l_resource)) (not (null (Manager.jstatic_TONE_DEVICE_LOCATOR)))) (JR.startsWith l_resource (Manager.jstatic_TONE_DEVICE_LOCATOR)))
            (progn
            (cl-return-from jreturn (AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (ByteArrayInputStream.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)) (jm_getName_0 (slot-value (AudioContentTypeDataFactory.jm_getInstance_0) 'f_MIME_AUDIO_TONE)))))
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND))
            (progn
            (condition-case jcaught (progn
                (setf l_inputStream (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) l_resource))
                (setf l_bufferedInputStream (BufferedInputStream.jnew_1 l_inputStream))
                (cl-return-from jreturn (PCClipWavPlayer.jnew_1 l_bufferedInputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (setf l_commonString (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonString 'f_EXCEPTION) (AllBinaryMediaManager.jstatic_THIS) (AllBinaryMediaManager.jstatic_CREATE_PLAYER) l_e)
                (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER)))) (t (signal (car jcaught) (cdr jcaught)))))))
            (progn
            (cl-return-from jreturn (NoPlayer.jstatic_NO_PLAYER))))))))

    
(defun AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (l_stream l_type)
  (let ()
    (cl-block jreturn
        (JR.throw (MediaException.jnew_1 "No Impl")))))

    
(defun AllBinaryMediaManager.jm_playTone_3 (l_frequency l_time l_volume)
  (let ()
    (cl-block jreturn
        (JR.throw (MediaException.jnew_1 "No Impl")))))

    
(defun AllBinaryMediaManager.jm_isInitialized_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))


(JR.classPackage "AllBinaryMediaManager" "org.allbinary.media.audio")

